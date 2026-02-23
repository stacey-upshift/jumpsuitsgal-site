# ============================================================
# Jumpsuits Gal – Image Downloader (Full Multi-Page Site)
# Place this .ps1 file inside the jumpsuitsgal-site\ folder
# then right-click → "Run with PowerShell"
# ============================================================

$filesDir    = "images\files"
$productsDir = "images\products"

New-Item -ItemType Directory -Force -Path $filesDir    | Out-Null
New-Item -ItemType Directory -Force -Path $productsDir | Out-Null

$client = New-Object System.Net.WebClient
$client.Headers.Add("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36")

function dl($url, $dir) {
    $filename = ($url -split '\?')[0] | Split-Path -Leaf
    $dest = Join-Path $dir $filename
    if ((Test-Path $dest) -and (Get-Item $dest).Length -gt 0) {
        Write-Host "  SKIP: $filename" -ForegroundColor DarkGray
        return
    }
    Write-Host -NoNewline "  $filename ... "
    try {
        $client.DownloadFile($url, $dest)
        $size = [math]::Round((Get-Item $dest).Length / 1KB, 1)
        Write-Host "OK (${size}KB)" -ForegroundColor Green
    } catch {
        Write-Host "FAILED" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "=== Site files (logo, hero, thumbnails) ===" -ForegroundColor Cyan
dl "https://jumpsuitsgal.com/cdn/shop/files/YaletownLife_200x.png?v=1613524177"                                                               $filesDir
dl "https://jumpsuitsgal.com/cdn/shop/files/YaletownLife_300x300.png?v=1613524177"                                                            $filesDir
dl "https://jumpsuitsgal.com/cdn/shop/files/02_-_Shinjiru_-Hoodie_-_White-_Black_Cat_-_Believe_-_Design_1280x@2x.png?v=1614304362"            $filesDir
dl "https://jumpsuitsgal.com/cdn/shop/files/02_-_Shinjiru_-Hoodie_-_White-_Black_Cat_-_Believe_-_Design_300x300.png?v=1614304362"             $filesDir
dl "https://jumpsuitsgal.com/cdn/shop/files/03-AnimeGirl-Danger-HoodieWhite_300x300.png?v=1614304067"                                         $filesDir
dl "https://jumpsuitsgal.com/cdn/shop/files/03-AnimeGirl-Danger-HoodiePink_300x300.png?v=1614304067"                                          $filesDir
dl "https://jumpsuitsgal.com/cdn/shop/files/02-Iron_Female-T-Shirt-PlaceIT_300x300.png?v=1614304007"                                          $filesDir
dl "https://jumpsuitsgal.com/cdn/shop/files/young-woman-posing-at-carnival_300x300.jpg?v=1614303511"                                          $filesDir
dl "https://jumpsuitsgal.com/cdn/shop/files/crop-woman-at-fair_8225c4ba-0838-43bf-bdbf-237f576aa0b9_300x300.png?v=1613524335"                 $filesDir
dl "https://cdn.shopify.com/s/files/1/0533/2089/files/paypal_logo_rounded.png"                                                                $filesDir

Write-Host ""
Write-Host "=== Product images ===" -ForegroundColor Cyan
dl "https://jumpsuitsgal.com/cdn/shop/products/102c0333b0040f81019dc38ac9760071_300x300.png?v=1597253247"                                     $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/102c0333b0040f81019dc38ac9760071_large.png?v=1597253247"                                       $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/07-AnimeGirl-Rebel-WhiteTee_300x300.png?v=1597025323"                                          $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/07-AnimeGirl-Rebel-WhiteTee_large.png?v=1597025323"                                            $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/05_-_Shinjiru_-_Hoodie_Gray_Unisex2-_Maid_-_Believe_300x300.png?v=1597002860"                 $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/05_-_Shinjiru_-_Hoodie_Gray_Unisex2-_Maid_-_Believe_large.png?v=1597002860"                   $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/04-Shinjiru-HoodieWhite-BlackDevil-Believe_1080x_2_300x300.png?v=1596733283"                  $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/04-Shinjiru-HoodieWhite-BlackDevil-Believe_1080x_2_large.png?v=1596733283"                    $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/IMG_20200803_101438_553_300x300.jpg?v=1596513759"                                              $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/IMG_20200803_101438_553_large.jpg?v=1596513759"                                                $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/Screenshot_2020-08-03-21-06-52_2_300x300.png?v=1596514284"                                    $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/Screenshot_2020-08-03-21-06-52_2_large.png?v=1596514284"                                      $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/product-image-1401204961_300x300.jpg?v=1595817923"                                             $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/product-image-1401204961_large.jpg?v=1595817923"                                               $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/product-image-1357615130_300x300.jpg?v=1595820559"                                             $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/product-image-1357615130_large.jpg?v=1595820559"                                               $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/02-0-AnimeGirl-Pink-Hoodie-Grey_300x300.png?v=1595908911"                                      $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/02-0-AnimeGirl-Pink-Hoodie-Grey_large.png?v=1595908911"                                        $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/IMG_20200809_121139_373_300x300.jpg?v=1597001335"                                              $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/IMG_20200809_121139_373_large.jpg?v=1597001335"                                                $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/02-0-AnimeGirl-Pink-Tank-White_300x300.png?v=1596514354"                                       $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/02-0-AnimeGirl-Pink-Tank-White_large.png?v=1596514354"                                         $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/03-AnimeGirl-Danger-HoodieWhite_300x300.png?v=1595890476"                                      $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/03-AnimeGirl-Danger-HoodieWhite_large.png?v=1595890476"                                        $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/product-image-1383354020_300x300.jpg?v=1595818241"                                             $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/product-image-1383354020_large.jpg?v=1595818241"                                               $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/02-IronFemale-T-Shirt-PlaceIT_4ec0656d-761d-41bd-8776-e2189a962ed7_300x300.png?v=1595312171"  $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/02-IronFemale-T-Shirt-PlaceIT_4ec0656d-761d-41bd-8776-e2189a962ed7_large.png?v=1595312171"    $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/product-image-272967614_300x300.jpg?v=1595031571"                                              $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/product-image-272967614_large.jpg?v=1595031571"                                                $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/product-image-542329878_300x300.jpg?v=1595823937"                                              $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/product-image-542329878_large.jpg?v=1595823937"                                                $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/product-image-552940086_300x300.jpg?v=1571712531"                                              $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/product-image-552940086_large.jpg?v=1571712531"                                                $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/product-image-542529879_300x300.jpg?v=1595438351"                                              $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/product-image-542529879_large.jpg?v=1595438351"                                                $productsDir
# Anime collection extra products
dl "https://jumpsuitsgal.com/cdn/shop/products/01-AnimeGirl-Pink-Tee_300x300.png?v=1595803375"                                               $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/01-AnimeGirl-Pink-Tee_large.png?v=1595803375"                                                  $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/4211f244363e919f61d2f82b8e982b2b_300x300.jpg?v=1595907414"                                     $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/4211f244363e919f61d2f82b8e982b2b_large.jpg?v=1595907414"                                       $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/e7d8e89a8ae2ddc14fba8f276ff4c2f6_300x300.jpg?v=1595890560"                                     $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/e7d8e89a8ae2ddc14fba8f276ff4c2f6_large.jpg?v=1595890560"                                       $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/98387f99521d4c3a96b8c02fdb8d8c5a_300x300.jpg?v=1595797040"                                     $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/98387f99521d4c3a96b8c02fdb8d8c5a_large.jpg?v=1595797040"                                       $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/a80e6a5d0a6e482cebe5fd35c64d0109_300x300.jpg?v=1595691075"                                     $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/a80e6a5d0a6e482cebe5fd35c64d0109_large.jpg?v=1595691075"                                       $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/61c91ba3cab467d4f6b5bd2ba14d3aba_300x300.jpg?v=1595657369"                                     $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/61c91ba3cab467d4f6b5bd2ba14d3aba_large.jpg?v=1595657369"                                       $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/cc377fcf30c60d394a7fca7b50ccdd1b_300x300.jpg?v=1595656915"                                     $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/cc377fcf30c60d394a7fca7b50ccdd1b_large.jpg?v=1595656915"                                       $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/b1f23f530200e3b2a328ccf5dc4d7482_300x300.jpg?v=1595690580"                                     $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/b1f23f530200e3b2a328ccf5dc4d7482_large.jpg?v=1595690580"                                       $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/2d5cd5c7b0fecf0cd3500cf3eaa62745_300x300.jpg?v=1595689984"                                     $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/2d5cd5c7b0fecf0cd3500cf3eaa62745_large.jpg?v=1595689984"                                       $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/f14a5d953bed8514f7ff068bf0e7d2ba_300x300.jpg?v=1595656051"                                     $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/f14a5d953bed8514f7ff068bf0e7d2ba_large.jpg?v=1595656051"                                       $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/9fd6ce2e300c1da00a9aa24f70879eff_300x300.jpg?v=1595631832"                                     $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/9fd6ce2e300c1da00a9aa24f70879eff_large.jpg?v=1595631832"                                       $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/284ea0a487067c448dbe250893d427b9_300x300.jpg?v=1595630685"                                     $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/284ea0a487067c448dbe250893d427b9_large.jpg?v=1595630685"                                       $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/a674993b5a049f802d01906821a6019b_300x300.jpg?v=1595627968"                                     $productsDir
dl "https://jumpsuitsgal.com/cdn/shop/products/a674993b5a049f802d01906821a6019b_large.jpg?v=1595627968"                                       $productsDir

Write-Host ""
$total = (Get-ChildItem -Recurse "images" -File).Count
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "Done! $total images downloaded into images/" -ForegroundColor Green
Write-Host "Open index.html in your browser to start."  -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press any key to close..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
