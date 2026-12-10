From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dotnet-sdk_11: 11.0.100 -> 11.0.101
Date: Thu, 10 Dec 2026 13:21:26 +0000
Message-ID: <600349.patch.6ad9920fa7ce@nixpkgs.nixlore.dev>
In-Reply-To: <600349@nixpkgs.nixlore.dev>
References: <600349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600349/commits/6ad9920fa7ce3276d84981fefcbf8dd52ad990c9
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210132126.lZvoOQ0U-BhLUsmn_BQxPVRkovFavWcwb3c5NG_nw-A@z>

---
 .../compilers/dotnet/11.0/bootstrap-sdk.nix   | 156 +++---
 .../compilers/dotnet/11.0/release-info.json   |   6 +-
 .../compilers/dotnet/11.0/release.json        |  14 +-
 .../compilers/dotnet/11.0/releases.nix        | 460 +++++++++---------
 4 files changed, 318 insertions(+), 318 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix
index 12002f7e2559..5e3c8adfe0a0 100644
--- a/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix
+++ b/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix
@@ -11,8 +11,8 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "11.0.0-rc.2.26504.105";
-      hash = "sha512-C33EHQmEOKqMVN2XjbYvnOP3Es6J1bORvWJizO/qBZvryXrQS0ireuHS8P2rxkqGlLsvzZTLWrtXtIYraNem4Q==";
+      version = "11.0.0";
+      hash = "sha512-RkPFHxgjzoPhOne9ujHLjGj1PnxtWTUbuntGPA0tRp4mXzvTamWNqO5h5JUj2FmPsPWlj73wY5JBUVWtWi13/A==";
     })
   ];
 
@@ -20,89 +20,89 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-JzEZRNFdYLktEHRK3ypD2kMavoGQ3bZMHbYr6GOMuX9Gg0GyzA4c/3gfpBIybGdEaJ23TPeeVJnCYCsBGky8Aw==";
+        version = "11.0.0";
+        hash = "sha512-NmDXtioFmF/8XbCH/jTtoX8vGoa4Pw60vmqfsUHF9kiZ0eS88oOajDJcL/T+GY1NFUYqZlzP4v1euHO5Ew9WFQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-sVCmZSwotXZh06ozP9Xh/Ym/FjllHp477xQhEGxe7EKGIC51h9sSpa7iwLao7NMl2VXwgUOOEHJaEUFGc9exdQ==";
+        version = "11.0.0";
+        hash = "sha512-sQe0emdPCBvY0eU5CIFAgMFHXFrji2Xcg8L2coj7+tM0voDcGmmasn86vgly33F33L85iM78St1s+sU9VbBYLA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-2exS2FHyzP4/98aZUGtLOnYTiSqpNlkNG+hYpA6k7UhM1SLN99xfmdTxG1coRI//8xflo3/FLHWwpB9QaqryKQ==";
+        version = "11.0.0";
+        hash = "sha512-aa91Rojg06L7XTiTJzMVs6mxnNdqDlMFDHADlnCW7D92vr12+QPPEjAA9JQFS7V++PSW0nTjoyOt7mJqXNz7ow==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-hTMpYTm3X/Idl8bFlFDKRooegyhzCqNPLkYbn4Tq99s96eUoWtb9i+OzlajfniREfdYFICNRLgmulyjSP/bXFQ==";
+        version = "11.0.0";
+        hash = "sha512-GBpS42JV6HFr3UyQxF1l+4eHEpWsF+TfzkCqLMCRHTlZMVdRpPAYZ7ulGgJrOSWyEaonq8dfRcQWO921t65V1A==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-lQDa/N2n9fET92E6GZTep4l87dfPOk+Ym84E8HJ8uUbjA9o0DB0I7SUVTSy9gfANjkWXRr6M9MeLoKOPCw+OIg==";
+        version = "11.0.0";
+        hash = "sha512-Q+UdOC3WgtWBYQGeqZvXnK1yleWvjUATwO4dZ4jeyvZsO7o0MtuFEgLG7Zk4Rwpiv2kU/Hg6KG4JRZHNTrQzGg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-82eThvZUoCPW5yGmdbGkkrp8IxTnrIf9eQ+srpSkSw+Ttc7K7QLrsXTY3+4cUtB+l019kT+YFmWSwRGvlsGm+Q==";
+        version = "11.0.0";
+        hash = "sha512-zkGuXWn6hvqiYaUrxV0UE6QZEZoZhEVrqfjppiWlw2zfavr3GBCQ3l6OS6JBAjC7hW/J78YqCFrA3OOY45D4GA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-xw0IF0lxMB9O0Mo0GW3dq/AR98L6fVkzah6cGZ7U4X5EskAXwktjp/6P8x7I9CdrGHbR65BGlxZItUgT2W2h5w==";
+        version = "11.0.0";
+        hash = "sha512-3Wu/iM/dd8zoiXU4IoVm0cnY/W5ItaIx6oYZdd+YsNPaGCVzoJ7pCvGZl7/dvJhYul8CWBCixf5HF8CuduMK4Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-R+QLUJqwo7idy5D0NAoP9uRfPWtEsELbbKCHLfmjVnoDyD2uOAP3J9X9ygVTGzulvXtxn7Gl2t6vd0pF60NMMQ==";
+        version = "11.0.0";
+        hash = "sha512-zt/Zq9OMgryacFiq7sXbUv71lG7Td/MpYDiUoa1BHUgauqWMOEuwxKjmn9lxKMxsUkUPtpA/7I4pYeJ2mwbZ0A==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-sVWv6e4um0YuMxn5Ow9ipuycsdpYQJlvzqg6FtOMrp44YjOku02WRdPEBuOno/ovhCeb+zpIdx22OATrDfJmnw==";
+        version = "11.0.0";
+        hash = "sha512-v+ZwkFL7RNA8zITberrf5S2VmavnnEsa1Qwjv59x+W/t13UOtGPadz9MqOotEw1kPqjw15FUL0tmidd8P9YWVA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-/toWQyGPT2fTjCb70+CBY7yLHm49EPWh0qJ4/OFjEpR9AD/g2dUZOsQwHXoJlNVNwOpJ2Jwg9xt7ut5ugOjOWw==";
+        version = "11.0.0";
+        hash = "sha512-AWAcuqqRA7G8CNR/7Gkb8GpncVsswsLiKUvDCfn6LCTU4WN+HIXr1dww5SXu+CmKedU9si5zvug2wZEIuJjEkg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-D6OPYnNLu/33XS7gbXSVRQP57r4BaZ095C9FSABEhIitT04Pg3i/y9jO8KkGBd/doqfuWxUVqIygq7x40nOwfw==";
+        version = "11.0.0";
+        hash = "sha512-2XLQrVXEHphNfjhCYKGkpTLqQ5Y42w8Ax96zgcYYM6jk7cQwYj5/eP1PwrjUxMOdxqffWXrll58n0tp1LLdpgw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-9GYuRIHvgOLeVzDihNGmTcVFc1BhQJyowM6Oju6AiE38VeJIdzl7GU7ezcTZlVvh2wJTN21jJgEaYjaezSqBng==";
+        version = "11.0.0";
+        hash = "sha512-jmd5E/MpDgZQHNuILvPzZWwmoO0B1ZpzFO0UZkOX4kwvOVZtFV6QKD8WRrNU/kc3KS8kIMEgsl6cdfUUyT6OTg==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-kSjWH5TR6G9p7bMO6x2R1UAr3f7HfCQNPzpU1ZnVL72BSGPNNx5Y0Mo1UEvpDMZ3cRJ3N4dGorUW9WlTagf27A==";
+        version = "11.0.0";
+        hash = "sha512-PXbtB4zdHlNDyd15huQP3jyl+Mg9ozNrrbLMOYybIz3SHu9pi6IRjVRYo4Wju2YDDF5MiqqVyC5X3IVEATqDww==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.ILAsm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-uxnybuCZHvFKHLk9uDLJy5JJpCr4ulXmRG7slb8P018ULssaiwc5ZQQbcOp1ETwIuIp92qqXi2tnIaViSzLfLA==";
+        version = "11.0.0";
+        hash = "sha512-nfmAKsBUW+bQlLHcqoOY/mRynAgZ44q6liTbWfzrUaIyk4bHYwSQt6TZ7Mthl+Q6oIxetFhFVfXK4FwhDcP9NQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.ILDAsm";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-LQYvg0IZ90i3Mxzkkm9YZO/iUVu6IYs4aaXMz6TddIAtOEWE1Nj/w7+yIVrsRjR9mS/4EoHEva+KE021V7ASbw==";
+        version = "11.0.0";
+        hash = "sha512-mvS1PV9lCspAEQUCXnBVGrzm10lJpMHzWoUJW3SkLP7604Ym/jpdKpM/cAu/JWMJUrMqq8an161Kh86NNG44xQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-yLqI19MBlNRmSyBbSXVJTvLpzIoEj/mm2OlteqxjCjfsQXjiZp/pFm6/Sta+2OAq1xGmfGd0Vw/NN4qiZVlPnQ==";
+        version = "11.0.0";
+        hash = "sha512-xJzsd0RejwW0QS3eeHdE7DOg0r9gChvOUdURR/2RgL5DTdr5EJv8mYnHsiKQ7RGI+oxy0zsvcJhoCkOOP7TDyQ==";
       })
     ];
   };
@@ -111,119 +111,119 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-2hsEUJ4MQt4ufogSq7iLu9gm5SvehdTGlW3oDuYSXj/1hCGXxsqonRBs9kzHq4JNIYTl0eXYwo1N0pjrLehlIg==";
+        version = "11.0.0";
+        hash = "sha512-V3VbsbAZcDWwyGK1HwrzQqA6ObroXDlHurPYzpvELA59drHf4FPv9XuBu5fZdhBiMpm/CVRlZSnLeVjdnpeZ2Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-uTSLzhuvhWslzfmO6uSUNDCDKGLVCfbFJbh7TygL+4T5x6askggK6DFLZCUzdAKqtOL4v4jK/3pEauW1vMIezg==";
+        version = "11.0.0";
+        hash = "sha512-lTVX2CM57vfwDLs49QSjmRzalPWmilKqia9f0BTMHPnj9oJogZC01zJwajpPJwnEUAFQJ2BxjzA1n4+QASpw4w==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-/9Ae+bVRuAZYG7q1sqhYBOocbLzJTvieyh1gDUjTAdNYIsJr+MphEszes1aKsVvkMW4jNO3+vGIjkMpbxuLs0Q==";
+        version = "11.0.0";
+        hash = "sha512-7G7Rtb4wsazwSr4Q8XOwwfjfSPRw2id2hcKCGu58tuatIXSMVqFbbJqFfmdY4KugZgSKZEzK6q0J/4Lj7kY4FA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-rWOxzM8IuQmToVJ+8uA7NKyEeNf8rAcgy5auxizgNG++HLkomeJexo/wCBZIgnU9zJZVZy0qVHkE6tmKC1M26Q==";
+        version = "11.0.0";
+        hash = "sha512-92vCWKQbiW9T2QgCRTwiHVHpxpv8fDAOiCRUnlO9QkLhd2oWGKJt9zhHN4mbd7Al/WmBwD+tF0Jt8Ux5Ofox7g==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-A2mytG36vwyQ1bOCYUIvKZLrcDq1QKUvQcJpDZ7l4Vp3lQBF6kIOlY5N+3n0LsdX/XZfGnvk4RWZ8Brn9UJmZw==";
+        version = "11.0.0";
+        hash = "sha512-H/5FYjmxS6EavtoMjj0j46mIWnm6UcxN9wNoUS2kT7T6p4W3cDgo39EwIvICHF+9c9IClm8pJV8APiN5M/oShQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-IA3i9Hj2x8gKHX8VjzoQa/+65K5KH/EzcZ9Wi9QI+vBJ6pTwq1fLV6+Cj8g/OB7ZBn1zlZRRqSOOLX6xlk2GyQ==";
+        version = "11.0.0";
+        hash = "sha512-9T8ZXN3SkJm44FH8jTmnLzA0mko1En59lwP44/+EYFRE3XicwNA+jmMD/69YOHhRl7IU/AH58wtbCuBjVERKNQ==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-KdeE9r1Z5Ycg5/Jlzk01WmFn19bxi2RCVkay/AkwmcJwcQn+SAT+W5AID3MSj47ufe19KMzoPxWeUMyaZWPDcA==";
+        version = "11.0.0";
+        hash = "sha512-VhPErZwrz0HgWuCiMfQ+1gI9QrvmPvIygyepgPrKRQwRUwpQhjxcTcB//5IBJ3y/NUSxKdDCAA6EYDq2Bk77Zw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "11.0.0-rc.2.26504.105";
-        hash = "sha512-lXX3Jk42asq7OI3w2Kmn3bgvHumEdHt+1UCKOunXPnYRlP5iHGkeUHWJSZoFIUCsSrDoxmzFERJZbwQ3Q1U7ag==";
+        version = "11.0.0";
+        hash = "sha512-q4K/FhMiozgVKxkxPeEb6TkotvLLEPdWXq+eZdDLlrqqVI5mkxI74dzlZEEvgxQTlXU83m1RRhqLZXkv0d1tgA==";
       })
     ];
   };
 
 in
 rec {
-  release_11_0 = "11.0.0-rc.2";
+  release_11_0 = "11.0.0";
 
   aspnetcore_11_0 = buildAspNetCore {
-    version = "11.0.0-rc.2.26504.105";
+    version = "11.0.0";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-arm64.tar.gz";
-        hash = "sha512-dumAYGoW7cogTNvmgmIgWx5BNI/onZZOqGKj29gtWrAXvbqWvoYlzJG+cfUCvahQ5A29Rv3Y+ND6G/a6GJkRFA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-linux-arm64.tar.gz";
+        hash = "sha512-EaYlxaFmJ8+zAXlWcPPuId60Cw0fFqykASUbO1qxAgXLXvhM2qJyWk5qmmJ+y57lgjGLdggVA5df7auITvfqSA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-linux-x64.tar.gz";
-        hash = "sha512-IabiG/64wE0yhKOooRhP9I/k8flcn7MgNrbmErRSnx1d+ndlBlck5dm/BZl531q405M4PPZFe3O80afpG9oqwQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-linux-x64.tar.gz";
+        hash = "sha512-T5TWWnxTS4LSUVPhx0DRqH2by8kYeTXWn7FPnd5fsoTmkwK94/4oGP+W6awMYtQ4Wqpo2Pbzy2ACqjnIWaJS8w==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-osx-arm64.tar.gz";
-        hash = "sha512-5S6huMkQOxP+uiX6AWb+H9p5a7c5D3ZLidqaJLobqToam1XpXf6IwDjIP08T/37E4Pyrv3tTbi5JKNMEpyKJfg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-osx-arm64.tar.gz";
+        hash = "sha512-YC0BTRu8YnfUr8kqau4RwuqRdzlmmL6RuwHMuwQMqgq+jAaQuSq6vrCdZ6DrYgHCfiBq4kJRp3siyu7CcwyVbw==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0-rc.2.26504.105/aspnetcore-runtime-11.0.0-rc.2.26504.105-osx-x64.tar.gz";
-        hash = "sha512-cHdPFVSLALT9TWfZwF2HClHYVkfBz61KtEELbZ89MdRV2py6QSu38Y38cb18onRHxDYRZV3bIeShPUONhEXK6w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-osx-x64.tar.gz";
+        hash = "sha512-zWNOAeqnJ1I+7JEzcGaDESGqtKoly+rTEab8C6A+o00hOLHYADgYO2xYRtNjk2Jr/6Xqa4hSabcrTBEKU6+U1w==";
       };
     };
   };
 
   runtime_11_0 = buildNetRuntime {
-    version = "11.0.0-rc.2.26504.105";
+    version = "11.0.0";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-arm64.tar.gz";
-        hash = "sha512-5xy/yQLxZZjZ4cV/XUI5qAPdri0IZ/D59dped1kDiLG7JBTVhuzmUC6Lf9G75iVwwJAXOUjnGj9nfNlwpX+hQw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-linux-arm64.tar.gz";
+        hash = "sha512-tiTmR8cuj2Kg0YaqlqrRsRNzLow58BC+b5XsAm/rJjMYfjPyTDr1Fo2qodm0uwu5w5b20XLRhmC5Zzu1B/qfRQ==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-linux-x64.tar.gz";
-        hash = "sha512-WduIE0/dkBL8bEP0AYGJ0z8/88yHFyL4piBddfEU8tn1vHFgU2GIjKD3SRGs4G+X+bQZ7rMW1SC+DCQQMSM5IA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-linux-x64.tar.gz";
+        hash = "sha512-0IRuetSmsH/j+3wDOjgeaTjsFq++C390VP8vm1gkfLvDV1jMeFr0JDhcRXLIAQYMvWVqgi72JPSQfTzBChaggA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-osx-arm64.tar.gz";
-        hash = "sha512-5Qd6lrPk4NlBn1il1ju5bodKFDpzEPbjLP/wNMJHF4uMMjbqpZSY/+3SLz/R4wPRgoCvpj9VGLMOwNhz+0F0uQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-osx-arm64.tar.gz";
+        hash = "sha512-HgmUPA/FgOR4FyaptyZLNeUFLHgSlhmxArKVlS9qh+GAXc6Fhk7aDdkTqzjaR2SbqWqAQ6Y43AvpeWhepvzHLQ==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0-rc.2.26504.105/dotnet-runtime-11.0.0-rc.2.26504.105-osx-x64.tar.gz";
-        hash = "sha512-IE3iFZufRFwQwwFQrgompmfvihyyvMl8UvCo+ZDi7fJ9SCngCOFD6xlD1Afthbq7oT3b/FEZqik+O9zpC+hKfg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-osx-x64.tar.gz";
+        hash = "sha512-HlzCyoSZG1NyBRdAgjNq2UHhYS6j8WMZOtZ66UzyF1LPWQOdkiXPF0gWXk/rlclTWQC795EIFEvmEE3xROyl6A==";
       };
     };
   };
 
   sdk_11_0_1xx = buildNetSdk {
-    version = "11.0.100-rc.2.26504.105";
+    version = "11.0.100";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-arm64.tar.gz";
-        hash = "sha512-LrrqJjuUKK8g+X/YtTeeEkjyFAHoNFtSkDh/9d7tqEZkOU2i+exIBFMFbDB+2KToa/Z1IZ6QSm4dBrFWUlqpWA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-linux-arm64.tar.gz";
+        hash = "sha512-z6JIuxN3YG6GhgL7W01m+ha3VGFWWTk30ZgvfyFC5t7XbXHEom79q5n4fEarQMPGcqsbV+9/olRJ7+WxQKVa9A==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-linux-x64.tar.gz";
-        hash = "sha512-VOlGMzkzfO9o9FXpfa2sCp4bSUFqOxVQS1dxRLJK5LTu1Oe6O6xQdlC2Ht9wTpd7RifTgE9MJojMW9abTy7s3Q==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-linux-x64.tar.gz";
+        hash = "sha512-G+ycyi7GibHoAkW4TytTyUQdGqbazPLOsnSQdov/qVlU+lhb0nXe8xBp2HTVQ9m6nmWR/preLb2fNOxcD9AFDA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-osx-arm64.tar.gz";
-        hash = "sha512-bnRzWfLXJGKmLwItwtbzc8zfhLO9wR8RCxeXuEatE9M85yvoo+GeUN2z+j7vyMlOZdY8CwPuGH+i3BgynRp92w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-osx-arm64.tar.gz";
+        hash = "sha512-bIl44KjySgS2mlOf4p7fDGjjJH5G4kr7SSDuR54s4SVrF/3wYm+INbnHQ3hMCLQOyyWr3Y3Un8mdBA2vHdtN4g==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100-rc.2.26504.105/dotnet-sdk-11.0.100-rc.2.26504.105-osx-x64.tar.gz";
-        hash = "sha512-VVKxeHM8BqReKT7iYaMlbc04xaUwKR1Pn3Lj7Kv+DEhMyvKzvA9sexeAQj0z4TTgSLhm4iPbcaetTwx7KpV2EA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-osx-x64.tar.gz";
+        hash = "sha512-jpyINcTR7Y4wRfGgDlgxsCj7CQFh0ay+tuiyaILLeD/xirBPR4E0v1G1OPK+y7+ZlzfBjxfFaO83+5SpGgPWpQ==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
diff --git a/pkgs/development/compilers/dotnet/11.0/release-info.json b/pkgs/development/compilers/dotnet/11.0/release-info.json
index 29a6bec3b85f..1c44b7affd82 100644
--- a/pkgs/development/compilers/dotnet/11.0/release-info.json
+++ b/pkgs/development/compilers/dotnet/11.0/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-0TOnTWuwt+zNv8lr+BlQdnaRwI+I+eJaN03pKrTTGzQ=",
-  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.11.0.100-rc.2.26504.105.centos.10-x64.tar.gz",
-  "artifactsHash": "sha256-W9G78r+e910kqBb5duvvy/ekbB2t41nDsBhvLTmT5Sc="
+  "tarballHash": "sha256-nEueMaMkbpFKp6hUdxmBq+pu633Q9jXEL+QmlOSnAUk=",
+  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.11.0.100-rtm.26529.118.centos.10-x64.tar.gz",
+  "artifactsHash": "sha256-YaqYZV48AjiZsICZxFMHJHCy+WkoJCluiYiG/gYpTaA="
 }
diff --git a/pkgs/development/compilers/dotnet/11.0/release.json b/pkgs/development/compilers/dotnet/11.0/release.json
index e716e9036906..548a54ce1e1a 100644
--- a/pkgs/development/compilers/dotnet/11.0/release.json
+++ b/pkgs/development/compilers/dotnet/11.0/release.json
@@ -1,11 +1,11 @@
 {
-  "release": "11.0.0",
+  "release": "11.0.1",
   "channel": "11.0",
-  "tag": "v11.0.100",
-  "sdkVersion": "11.0.100",
-  "runtimeVersion": "11.0.0",
-  "aspNetCoreVersion": "11.0.0",
+  "tag": "v11.0.101",
+  "sdkVersion": "11.0.101",
+  "runtimeVersion": "11.0.1",
+  "aspNetCoreVersion": "11.0.1",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "297acf930fb0f5c07fd4e51d78e521b4ad2e5d1f",
-  "officialBuildId": "20261029.18"
+  "sourceVersion": "d203efbcc95e6e682202de9bfe890a1bfd20a3f9",
+  "officialBuildId": "20261119.4"
 }
diff --git a/pkgs/development/compilers/dotnet/11.0/releases.nix b/pkgs/development/compilers/dotnet/11.0/releases.nix
index f22c2cfbce12..00c7042abe95 100644
--- a/pkgs/development/compilers/dotnet/11.0/releases.nix
+++ b/pkgs/development/compilers/dotnet/11.0/releases.nix
@@ -11,33 +11,33 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Ref";
-      version = "11.0.0";
-      hash = "sha512-T9BWMgotaWwAXEEVKvh+5ShetSaGVkGPnb9KTSJn12kOy7fsta1S/l99min5DOeeTdXQnz0M1CwoVwHS1iWBCA==";
+      version = "11.0.1";
+      hash = "sha512-B41XvJ3HglXA2bUhxXNryUWo5wiJwVkwfPNdwKFwNb7lZd5CdVVoeADlkVRnKUoSnS8vcyr1n5BblMr6soGpuQ==";
     })
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Internal.Assets";
-      version = "11.0.0";
-      hash = "sha512-OSIHbLWOZLU9jSSEKDsGD36pHyqIAybehalwYddzO5MYAMR9yKGwKGWOFzPYvS/15zS3YsTqygJTkHYs1jNg0A==";
+      version = "11.0.1";
+      hash = "sha512-PnBhDnQNLyC4JdmwyIIM0lk2r6mwlu+FwEmrtLwmcHNQIKlkrls7+FZzQwxY+hQF+xdChj4OZ4dP+EkcsLou2g==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetAppHost";
-      version = "11.0.0";
-      hash = "sha512-hs0BN6Xi9cxFmpaofsHtttL4TbY4TFm6DT5D/hE+UcCxDDZYv6ooQHypjLP5CdLidy1OyyUmwGvbuf+5JieaHA==";
+      version = "11.0.1";
+      hash = "sha512-W9iLZvuvqQYRx8PloGp4MXw8AqmB2Z64hJFz2ARXxREz/ItWO+py4d0beurNMWmUXqIj/MrvhNTyToGjrwTnfA==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.App.Ref";
-      version = "11.0.0";
-      hash = "sha512-ayOUxbNOZF/+5LIvk+x4a1MVWzezfT21L51sUNjrSPXI9hXyy1RhHGvnzzsFCaY2fcT++B7sXjY2mRtf/GFz9A==";
+      version = "11.0.1";
+      hash = "sha512-auJEd70aJB8bbIUgYwEI4W215FRAcOTIBVTzvF99oao8F+VODo6uFk8EO9kI2iw1tPs64AsvkJ+TSYOTzcW8pA==";
     })
     (fetchNupkg {
       pname = "Microsoft.DotNet.ILCompiler";
-      version = "11.0.0";
-      hash = "sha512-3rBJqAlEO+erUgcJ9xNRxB00kBSSsr2qKYuvRKFAIAmnqO3tGb3mv0/c1CWN6gyvzLhF9qf456oTDyE55yJ0vg==";
+      version = "11.0.1";
+      hash = "sha512-A4McmLq8vX1bjT0n/X/JSqgPX2WfAsyqj+928HkIEVEdLXM+VXkxrnv2UaXoXgFPq0yAuWCp2tmzVCNBmmbRSw==";
     })
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "11.0.0";
-      hash = "sha512-RkPFHxgjzoPhOne9ujHLjGj1PnxtWTUbuntGPA0tRp4mXzvTamWNqO5h5JUj2FmPsPWlj73wY5JBUVWtWi13/A==";
+      version = "11.0.1";
+      hash = "sha512-9TSTAXed0LFc0MZHBGn7s8yLdnbpn+PKo2uW3AfzjfsZdQfcEVUsvQHBseeU99uORNt0HQLUJtyIyG5l2E9Img==";
     })
   ];
 
@@ -45,118 +45,118 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm";
-        version = "11.0.0";
-        hash = "sha512-u0pDMmOLuOqkCcMVWX0HO9OOdC+uU/tEgM7C/moTbrmFPJerQ2fbjEN7zNJ+KYtH4jCQ5XzTbIsoymdMAIr+gA==";
+        version = "11.0.1";
+        hash = "sha512-CvhqRH0Gk6IDmjbXLZ4BO4Gv6hX0pRxhzGobI7F7Cl9McHoDEhA8pJ8B7ke5kryFWbEul27k4q07GthpfAodsg==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "11.0.0";
-        hash = "sha512-NmDXtioFmF/8XbCH/jTtoX8vGoa4Pw60vmqfsUHF9kiZ0eS88oOajDJcL/T+GY1NFUYqZlzP4v1euHO5Ew9WFQ==";
+        version = "11.0.1";
+        hash = "sha512-h7HvawXi7I7v7vKHSxvSIatbEoUfTTIneJmMJcHMMsXXYU8dgNwcd4bB632ce5I+RK3gmj3JI06e1EQO6WvwrA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0";
-        hash = "sha512-GBpS42JV6HFr3UyQxF1l+4eHEpWsF+TfzkCqLMCRHTlZMVdRpPAYZ7ulGgJrOSWyEaonq8dfRcQWO921t65V1A==";
+        version = "11.0.1";
+        hash = "sha512-D9A5E8Rej399ljYD45+TlV3CvLMwb8eNPm6Q5j17dNw9r9gAjJr8iL1CYPUXk5C3LdaqmCkEDHMTp0CsMuAXzw==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "11.0.0";
-        hash = "sha512-Q+UdOC3WgtWBYQGeqZvXnK1yleWvjUATwO4dZ4jeyvZsO7o0MtuFEgLG7Zk4Rwpiv2kU/Hg6KG4JRZHNTrQzGg==";
+        version = "11.0.1";
+        hash = "sha512-kWFDtNAbZFFQqzoxBfGdsGtux61oVJmcKfEbO4SbWOJdHwPtXgA0bYSKRaIMBQ31Bw+QjPTE7tkvp7Qn2IwhmA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0";
-        hash = "sha512-zt/Zq9OMgryacFiq7sXbUv71lG7Td/MpYDiUoa1BHUgauqWMOEuwxKjmn9lxKMxsUkUPtpA/7I4pYeJ2mwbZ0A==";
+        version = "11.0.1";
+        hash = "sha512-TzvL5Ag9ATz4S5yrbb9mr+66Uv9VMf1lztR0OSCyoTzgH4fdXFpR10xUB6yG3+wfMej6d5oYcUeilwRGHhCe3Q==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm";
-        version = "11.0.0";
-        hash = "sha512-zZOw2mGIt6uffkMlPjjL4ynDNLQmlBxBmbic9sjNM/wmG/GTbirX7NaSXU4Gv2CUpEbfTE2EdI4sbmGPiSrU1A==";
+        version = "11.0.1";
+        hash = "sha512-Ii2IFmTGgHinxvehEWPhYR4RnI5fsiTiSble/yAhj3AbOG9UGmPHA6RmQQcX2I3syg78blDJzBzx9cYZkBxX/g==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64";
-        version = "11.0.0";
-        hash = "sha512-ne7KTc4ahag5Tc+bNUt13debOr34zkqF4QzG+6KmMpW6gEEKTkfpyYxkRYbbLYm/6RvfVD5qriMW+e5Bg/EeFA==";
+        version = "11.0.1";
+        hash = "sha512-GrIG3/NLjeBPLOnPlE93Nxmu7l7aR0SH5s+WVYLOPd8OT2H4GzT/oMUxNrcZXx9CQnpJ73Q3wm8AWwHmVzJyYQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0";
-        hash = "sha512-q9MeJRsfKe7eUgy8lYqRQ8h05kbzpIICTdaxEhw0YgH6d9EV8XvO3/3z27JtmsVML7B7Pg7C6y1/+rNNapF2Vw==";
+        version = "11.0.1";
+        hash = "sha512-13W/GdWNzFAUyXkM35ExQNAJ7XzKpCIR9ce1WWasLpJl6Z9lL/uodV0fSNQCRt2TTedJC9ZG977JFQY0rDnGqg==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64";
-        version = "11.0.0";
-        hash = "sha512-qb+zrVUr3PuuaoEdB7pTnJloY8CKdgR+tcPKJVuSJ46QK1LC3c1ipnuk0qfXu5uQA5f/r6+ADRvk3uMeqUbgEA==";
+        version = "11.0.1";
+        hash = "sha512-hP6Rr/28LASl2/Joi6xaOD9jprGwuu7d2Hleq+FhJosoYiHOtP0y9ahD9GzurNBbfeo4LulTyDpuF88vVlwQKw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0";
-        hash = "sha512-T5SXOaUki+dUpBpK8cx19Mq7D+GDcFAhGjnlynmPWYxb2Fb0uHKJY2puaddWykc6Lk+p+9EYT6rqv8xS5DihOA==";
+        version = "11.0.1";
+        hash = "sha512-U6r9fTbUQ7aZaQJLt4F8VXRbotgcexN3pN5fCwyJoM/4IKFWQnAuDHfFUkGTmoHrUE1nsEKMk7RK/IalN4i2Qg==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "11.0.0";
-        hash = "sha512-v+ZwkFL7RNA8zITberrf5S2VmavnnEsa1Qwjv59x+W/t13UOtGPadz9MqOotEw1kPqjw15FUL0tmidd8P9YWVA==";
+        version = "11.0.1";
+        hash = "sha512-BQKCmtMr/Yn5s4fOFr28gARSGDC5Ii+2jaoQYPjC9oKPyQu5eSTk4XePKhL0gAOOz5J/8qveIlipJA5TGJXf6Q==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0";
-        hash = "sha512-jmd5E/MpDgZQHNuILvPzZWwmoO0B1ZpzFO0UZkOX4kwvOVZtFV6QKD8WRrNU/kc3KS8kIMEgsl6cdfUUyT6OTg==";
+        version = "11.0.1";
+        hash = "sha512-H4hNs26Hbllx0r+I4g5fvl5qKG7HNJJn3Oju9loeHwEX9nkmmY5bgdjQfJkNSGDqK3ADkc38DVSUY64TXeqSjA==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "11.0.0";
-        hash = "sha512-PXbtB4zdHlNDyd15huQP3jyl+Mg9ozNrrbLMOYybIz3SHu9pi6IRjVRYo4Wju2YDDF5MiqqVyC5X3IVEATqDww==";
+        version = "11.0.1";
+        hash = "sha512-HfLyXkBfk9OxarQQ7DGoaK+shX/un3lUus2N2ITW6iFhJj66EDeJwfvqWMCTcnqFHjLY4kGaMHnWf7R1xkodGg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0";
-        hash = "sha512-xJzsd0RejwW0QS3eeHdE7DOg0r9gChvOUdURR/2RgL5DTdr5EJv8mYnHsiKQ7RGI+oxy0zsvcJhoCkOOP7TDyQ==";
+        version = "11.0.1";
+        hash = "sha512-76mA9vC0X2hMBPSVLG4fbalODNOowzWxruHBPulEpSv8ZMFeuLtqRF4bT95Un8E4RPsvHr66oJ33U6R2Pz9ZXA==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-arm64";
-        version = "11.0.0";
-        hash = "sha512-nPMMPwd99663FCtMcny86KgvBHYrAN6sNAm7jTAEOrh/mhNWAKpaOKj6mcwapx3bCZsmhUbIBUuo9vBnwmu5Zw==";
+        version = "11.0.1";
+        hash = "sha512-kvk/usoCS6kw0R5Y5tRCds9DhZ0L/heQ+GrZcT6Uk79lrgcY7iNgqZdGdn9tqPEhmcvs6RzSyCKCBSGXLqIW/w==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0";
-        hash = "sha512-HuQ7wOkzrG6QhKmKjx9bOmMQEuFtpLVc5XV2sD18WkqYDJFdhuLgU5MZx3Hv8eaMCMASA4YRuTuNVGkcaQmDpw==";
+        version = "11.0.1";
+        hash = "sha512-kVYfMh+3Npa2KuGLogh447Z9Qi+AGWfIaprw2IpSYMdmmaTOcFSxYG6CB4JeT8AakRGVLAdZaJs21Mpxe1nIFw==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x64";
-        version = "11.0.0";
-        hash = "sha512-S/6imyAhWNQ5lauOZ6lkR8FzHeeHQQnghY3q2kLWaTScQQfAerUeOWT/wUgOGEOT1YUhdO/qtC7GSatCrF4ENQ==";
+        version = "11.0.1";
+        hash = "sha512-wGjxw+uoFS5FgTg1LhcqM/PdlHpRr9ZXOCf+qBbiRr8FW29/lE9EHym/9gFWjCDmRoLPCWkyG66t4d/ik1Qx/g==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler";
-        version = "11.0.0";
-        hash = "sha512-q2E3tiO9/AYh1yaZID0XrM+BRHOzH1Pzyhx3wPRm7CuZbjJhIxLncEojAnKVcXqK+ljq8u/2IJMVBfy78of1FA==";
+        version = "11.0.1";
+        hash = "sha512-iqlB2YKpL5Chnis/spG4MIRlk/4Zgr9umXZjf3U0MvVZZdcB5YDr+AeqA0KpwIMyq3RZkSoXQksX+4K+MzWcuQ==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x86";
-        version = "11.0.0";
-        hash = "sha512-3JsDjxldjNm+dgfSBj2wPDvYii+1R8N7lAEe+cKp9UuNsmwMPw5RVS5y2HXaVhvH7WGMMTZ9tcSSJIJjeF9ccQ==";
+        version = "11.0.1";
+        hash = "sha512-JJjD0Rw0I5RESWw2uWp1jXvpXSlUFDjOEck0oZfqcaK+HrqT78pN0wSYBjxwY37iDbLMLDmSLUTA4wq5lVToDA==";
       })
     ];
   };
@@ -165,452 +165,452 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm";
-        version = "11.0.0";
-        hash = "sha512-f+eY6ez6hHBY7d+Xv3YIHDkcEUpTwfDU9ktz8wgP57KuE4TmaS+QA0NTlJ6m9AxawTxhd3nmuz33tOu+3HZVhw==";
+        version = "11.0.1";
+        hash = "sha512-ZcW6T2U03VjW4fA0hUCFENtWgemoOogp86ukA1JhJa5mnTxc1tepKIYTGwUU9cidFXBTFVSJyAWLMpz4L5EA5g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm";
-        version = "11.0.0";
-        hash = "sha512-6AAOPY0b3eAZYafqusLl5dh5csK0bL2aP/j43N3Wd2uthXZ5rKX0zlEbJPWIdUeyEK++vQtrfndNkxNpBYEwRg==";
+        version = "11.0.1";
+        hash = "sha512-WasLAx2kR53sEB8CYCKHCvJkIYJW2mvSAxWUo1hNfB7OP1vsjECPsYMvndB5WEbtjjlI/toSti833clraDHRRg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm";
-        version = "11.0.0";
-        hash = "sha512-BpdcM6l9Q2y2M3p7GHSNaow5C6oszJVc+8/aUkxIutXKUHJ8cAga0Wu1OdqXsV6SAqgwSXsQnUOt3Ixpb7MW1w==";
+        version = "11.0.1";
+        hash = "sha512-1xN5sanQFZPluLKAe0T3XZgPKlAx8rDkBWvPJ51ZeWlAyXyiLNc7WBzCo7Au7tzaDl9j0V/FglPCH/Yy8xYdzQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0";
-        hash = "sha512-TLN0UJ/TS7qOnCk1K6CEERu5dgU0Ni6yTBLKccKh3D999EV54cdQftRr7ZL44zumnd+ZH1ZqG6HwNkJUAWDx1A==";
+        version = "11.0.1";
+        hash = "sha512-5K5l5ygeBBAgdsDDHI28LGpfya3VjppTUiRaIKDeBIkkzS3AZXjpxK+CGlZYC5cWfpi2G3c6bF+50c5xxqtEKw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm";
-        version = "11.0.0";
-        hash = "sha512-MY4SQcjqPI7mTBs93pFMGyyYHUKFgDvCRqLjHclQcWZzolwb4dby7qTdzWH3caaJe6ue/xQHt29gxpg1BVT5yg==";
+        version = "11.0.1";
+        hash = "sha512-EOvIwxLaVaFRbJntKCxPXX6xsJAm2cAT7FS384YgLRmPWZFrZt2NOpTYeRT5OD4kMcScbOoivg81Y6SCYqacPA==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "11.0.0";
-        hash = "sha512-V3VbsbAZcDWwyGK1HwrzQqA6ObroXDlHurPYzpvELA59drHf4FPv9XuBu5fZdhBiMpm/CVRlZSnLeVjdnpeZ2Q==";
+        version = "11.0.1";
+        hash = "sha512-Q4YL/fR3wj/rk6CLC116whGI2Zf1AJWMiLFozDTeMFEoLyxtD7Eqp8ZcU/x3gHKYmDy3o0mKFQM79BKtNitRPg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm64";
-        version = "11.0.0";
-        hash = "sha512-toxKEygvaPBAhMGIX5+yy9HsrVV5mbqJq2xlfJWs7DiFtqH1xBWlTdfdfHAyLZQkBr2WBYSpp4QDlmYQA/kWpg==";
+        version = "11.0.1";
+        hash = "sha512-bovgcXYmtzN0dBWHdb9xnMZTOFwJbok7HwKdsM1Va1lOCb+gWVyb9j7h67sRkEtLqNlzZLRBCYL/X9Bc16dJCQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "11.0.0";
-        hash = "sha512-lTVX2CM57vfwDLs49QSjmRzalPWmilKqia9f0BTMHPnj9oJogZC01zJwajpPJwnEUAFQJ2BxjzA1n4+QASpw4w==";
+        version = "11.0.1";
+        hash = "sha512-IzeXx3rq6VmBIJauijqm9JOBZax1qeBktBfRej/JNFRyvC6tcrjUQMDgZqrRmereQguIAmkBg3pGfuFkuuRyuA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0";
-        hash = "sha512-NJs6HyiTYX38zWgaZtQsRRs8i1UHMyJRo4frCCTaYnFDL6Z+6pGyHIVry9Te0Ss8OJFrT2Wg3jL125JzkiTCWA==";
+        version = "11.0.1";
+        hash = "sha512-lcqsyuCyst6vuQC6Lpn0YfFxt0s35ClD2zSw1D4wy/0US7jNQCJzZVp8kP+MQyht2N8zSXkCsVTYnQ+6y8rnow==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm64";
-        version = "11.0.0";
-        hash = "sha512-n3dxHlyoLZPOjeQ2Ueb/lgKmdjF7BoshmJWGcd3J5V5v4l6fO25McaMLJGR3OFWRa/dIlcCAADcg/FC4Ez7Tag==";
+        version = "11.0.1";
+        hash = "sha512-ATW6QTFyXZ3N4IIMmyxrLfVWK+ZQUwvlS5yHEuje8rLmgw5GuWlxJzovcmCI98Qjq09Fk9gCYnk4wH/gSlNT2A==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "11.0.0";
-        hash = "sha512-7G7Rtb4wsazwSr4Q8XOwwfjfSPRw2id2hcKCGu58tuatIXSMVqFbbJqFfmdY4KugZgSKZEzK6q0J/4Lj7kY4FA==";
+        version = "11.0.1";
+        hash = "sha512-mtRf78HKmXGm+hmrNHjFHpUgqWtWi1pegoC+IH8Cj5bX3VpyNDUFtxpbIwuqQ4iVQGCwUa5NR1cv7lJiyFGsIA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-x64";
-        version = "11.0.0";
-        hash = "sha512-p9VMbSVN0vWAf1oj+NTm2Yuki5lU+7evJplPeiZ2C89B12L6Y2JrTAdzvETFKFzHPxn/4cRmy5tI4tJ/Ed5hbA==";
+        version = "11.0.1";
+        hash = "sha512-VpQsMA90ZXQsgOBeftO6B8jn8iST0q+35441J3j774vbURa4zmcYkHa9qnJ4mCjC8qEgc4tlb1hDkQL+lAhGYw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "11.0.0";
-        hash = "sha512-92vCWKQbiW9T2QgCRTwiHVHpxpv8fDAOiCRUnlO9QkLhd2oWGKJt9zhHN4mbd7Al/WmBwD+tF0Jt8Ux5Ofox7g==";
+        version = "11.0.1";
+        hash = "sha512-8uzOfy42SCJJ36mNqCKNV8gyaf7Pzi/IfnAmIKaYfTnpbsw/3i5j2XTX/xO28A57xkuKrd4L5iYnR0EALJ4tMg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0";
-        hash = "sha512-mYxTR23WyWk1zoEfXJsOeSL8MKNTE2hq4H5hzRyUcSmaOWi8EnO1Jwhss2LVf8MZ1PwSNcYHUAhGNTR7Sng9fg==";
+        version = "11.0.1";
+        hash = "sha512-NK9J6QoaUnMq4GhRGAymgam2sKkE7fj0VDAjnCmlWH+5P69UkEffHRnAQOZP8FNyo0TRHkv3xl/7vBrvlFdCxg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-x64";
-        version = "11.0.0";
-        hash = "sha512-16cihOE7A495QuTyafvX5omOfHhTKMsWGMjz/YcL+X5xo6eSaPLz0xGXCLnKK71JH5b4gtTa6pcU0K2GqNPtTg==";
+        version = "11.0.1";
+        hash = "sha512-Z7Ed0aRuvTvRfwerSUwLsdIl94gUEOs2YnmYaU5KcpLJ3yXYfs4JBej2FgRNpDFGgg2IwyyEA5H7SYv6gKKAYw==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm";
-        version = "11.0.0";
-        hash = "sha512-olJxdcb99llzobwmN0i+5uHfp6eGlmZ/G56zOVknZaIjHJ4nmlYX90g8w4/gFR/5VSYgUQqNJN9lL0Et4KsT2w==";
+        version = "11.0.1";
+        hash = "sha512-mW5RmUnWOMA9FTpWX1vQe+3YQogqJ+5fJjTCkiiSzn23Y3y6FcFxWl1MI5u2YraXgs6UTajo1fQJx0HbbQT2NQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm";
-        version = "11.0.0";
-        hash = "sha512-gtT8FBMW46V/+AlxSyPdUrf2bUkKnYyuhHB2qRovyAmcI0xTWNJiLCPyAm2C7iJVhVjTtBXfnAdU9Yg/lmvdDQ==";
+        version = "11.0.1";
+        hash = "sha512-wHB+DMXErjMeiUv3wJ7IgqwGNVfuZjiIhhcSfCsP4g13HF0xkmuk5xcdfRUQaA5YKC1qznGEMD87RgC8x2QxXg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm";
-        version = "11.0.0";
-        hash = "sha512-75py6MvojGH09EmRnzX6/7+vS9CP1ccdaYiJRAIAGp2QZkg3LxiVP4ucpp3FeXxsvPlgykskjREUIfYv4PgTMQ==";
+        version = "11.0.1";
+        hash = "sha512-PMghNz9YH8/ig/iuJc9/BeQQ7c5mLidAd4uK/eP3Ssgsz8zBAuiaMXPyT2xbu+95taUbqXI23DN9vyt2EAm+Lw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0";
-        hash = "sha512-7Z32KMPRiNiNz9hNfU9C1XD6nwCLvWweOUcxOPLgd0IOmlnXMrx/mWE+oxrALShoC0Um+a7uGtK95IHHi+xeoA==";
+        version = "11.0.1";
+        hash = "sha512-crXz4jumP8+WknBxb7vm4xy5fMthyq954L4qgO6mtsGeK1OpSS5odEWkGzx9SHvouRjUbO0DtN9AP3cSn+/jbA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm";
-        version = "11.0.0";
-        hash = "sha512-I0xdqbcpQ0r6dxnOPsZ98Cys0M3rYYM+rVCIEJa8FnmtBcm/A23ctL/rXqP37nfeHYYHFvGyHqquJ9H37bwKFw==";
+        version = "11.0.1";
+        hash = "sha512-I0GQAwWyeaT9MChXuOtG4IozrHA0gV+oZ7aObkSZnyIAbxziVkHcAsTH/3DTRcGXpsC8dXjuBvBuKwl8GHH2XQ==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64";
-        version = "11.0.0";
-        hash = "sha512-xHa/iREYE9+eXD+5zzIp0zrdC36ynD1JCUgsvwcRP1aPPDXNBjBsWAxZ/QjTyg1maRodmQZuhGQaPPCQyhm5NA==";
+        version = "11.0.1";
+        hash = "sha512-d1vHyAjH/GdqDm1BDy5c9J4q0D6KSWepUov/0J5oWL/+JY21NGyYFMPwNt2TDRoaAwo8M5vAWvyXysA86q8ENw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm64";
-        version = "11.0.0";
-        hash = "sha512-htiAZf6v408Sy2KWvnr1OyG5iA3j1QVZU/skpgQBq9lVoeSH3W4VnenkIkGZX9rr9OOkp7ltlV3kRxJSiCTnNw==";
+        version = "11.0.1";
+        hash = "sha512-3Q1zS59f1hAbWAunreTysm6yBV8IdKIZSmpNrbiNk9zwCJxchwHcB2abQpV8wk+Vk0R9kJM1LwRm57yK/aXT7Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64";
-        version = "11.0.0";
-        hash = "sha512-LKNz0mdfU3NScGQ0QA54EtXvNAgD1AHa8ikVFkBTXii9DRs2r0CepjWHQS/YNDPHP1WIqJ4kUvPG9y2i98yLpQ==";
+        version = "11.0.1";
+        hash = "sha512-Ov/t5JHAL+XkSq8RZ7hal/9IcE8Sd7KyB+9SpVbr0dm8IukmxnQrWpHl5fp9RnyjkIWJzRBV1UuSn1/VRW98vA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0";
-        hash = "sha512-tDB97RXC9g0LgXMmQKLUxcIWmVOrIT76M+hOScJSmdxfBuN8DR+vd0/Qz8x8jhL6V5GnFbMb4OzuRpMZBuCUjQ==";
+        version = "11.0.1";
+        hash = "sha512-OuS1yvuFCz5qDEmAIFlJ7cJ+0Xi72mOpfi4mER1w0fD8s7eqURSEPr5m8AL0IBKej/54KT3iKcriP/N3NQSh4Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm64";
-        version = "11.0.0";
-        hash = "sha512-A8EYv/vgD5ZGS8MTTuSPjCZaxp2An1UTA5GHPtTTgw2cSy9aze16xCV66/shRaiaWmUl+Jfci7w9tGKj43jjtg==";
+        version = "11.0.1";
+        hash = "sha512-aNk9ij75h+DRNSZZJNMrBDugc8EtHH34T6XbKUKSn7YryITZUYrszLCGrZKiRBASpNjYNwGjGSzB8VousByMlw==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64";
-        version = "11.0.0";
-        hash = "sha512-Kx4BBcdR5IRVCR9PDZj6BOMxOxAOha0P3m1G6ZpYHYjij16TBbnO5xDTD7kU6pakgX7OD5o2rkDzkgZd4id+VQ==";
+        version = "11.0.1";
+        hash = "sha512-is6sWk0ZHkm7aM1N4D65bQqYiOVmFidzpgxAJFM4zlwhXgN3wew5yIjrXU5WoeC1nVwR6MKrzowKC6px+YgZjg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-x64";
-        version = "11.0.0";
-        hash = "sha512-A3/hyuFwsTX8taXFYSAgsCBsmWpWSQqoZuMUntiFvEGByXQxXRN9Z+lC4Zi/vma/KAjaDbvEJ5wQzzHW0inYhw==";
+        version = "11.0.1";
+        hash = "sha512-nvBTBi/mKQyW+q8cku1RvLAoAj8EHBevfb2j++GXr5DaozI/F1b72hwGNus4Qdk69aO884FeOu1ZO6/oXDkYyQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64";
-        version = "11.0.0";
-        hash = "sha512-HIKBjFeQGIggKEBjCjMjx+Wdz0eqS9LUCYscK6ikKK1LdzkGzhuGOccIitEcINu+RzYrZ4DoNGMRR8K1ZD04vQ==";
+        version = "11.0.1";
+        hash = "sha512-x3kL/rfOxOEva3u8ZjHBzzaNVP42EOh3cRfh16D1qG6hmYm0K23Q6xpQQWVKleKq1zhzvNa1VoYzGp88AatdhA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0";
-        hash = "sha512-s8eS7o7sXq1LvSCbnd4pPFoVGXgnM5jS7Eoxq5vxCSHX6pUX/CP4e7StWgIMI1XL20Y6hMyoGKdhtJobBXx2OA==";
+        version = "11.0.1";
+        hash = "sha512-NgIL/D/TDLtzX9c1QIg4ks6s0qtlDHUAR5Fxb0+/+KSUuNX9lpxWXCIU7ctXa7TKtc8zep7JAoEmwfxhYyMQAg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-x64";
-        version = "11.0.0";
-        hash = "sha512-kF9DalxkiPeOjwyR5b8corgkVdReLaZDrqVOYJGse81Qwsc5hi3YeHqTNufkJciZ5GDVeYKil+0iNUzualTHkQ==";
+        version = "11.0.1";
+        hash = "sha512-QVZAslahrpEyleonm9yDWlX46ShzZgzPwUJnLbt1OiEGHzTwVWTx0ESfHody+CGmqk3D/86jhjwgdlhhjXnd2w==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "11.0.0";
-        hash = "sha512-H/5FYjmxS6EavtoMjj0j46mIWnm6UcxN9wNoUS2kT7T6p4W3cDgo39EwIvICHF+9c9IClm8pJV8APiN5M/oShQ==";
+        version = "11.0.1";
+        hash = "sha512-ti+01KipnrEWeWCHjQEDtnuOwZBRgRVI+CRPkN7mpMEU2VCvWrf7KYQEzVjqlbHwlnZkyPmGq+qRsxxlEmbBsA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-arm64";
-        version = "11.0.0";
-        hash = "sha512-kPhRg+jIzNe2EktJ+SaJ9pxAG3yxx0CiFjfPJMdhsbOv0ulhVBw6YLXN87LSjxX8KijJPJC64lYEcj87BPi7yg==";
+        version = "11.0.1";
+        hash = "sha512-1NhYu+9pwj+qff54k5ITl4CwvzPnZs/QR3P31nSD4HvzNjuKDrWCohF3E5eiiy0i8qUlgL1/FVOcFr5C0POyPA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "11.0.0";
-        hash = "sha512-9T8ZXN3SkJm44FH8jTmnLzA0mko1En59lwP44/+EYFRE3XicwNA+jmMD/69YOHhRl7IU/AH58wtbCuBjVERKNQ==";
+        version = "11.0.1";
+        hash = "sha512-wJAo4mEIGGiCo1k5HpLHLtpcwyBm+P63HT/EdXMJBegIZjBG0+vjISNqGjc6NipKvi4VH9F0Y2Eh1wOYO56bVA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0";
-        hash = "sha512-oBB753DpuMA40AwLZUkh1qaEwIw3jA5YunnkRex6ylrlyiOwWZ0E8qiPL/I34tYX49BVUeBLC1vN4FbPQTOcpQ==";
+        version = "11.0.1";
+        hash = "sha512-/gXDiqvJCFuNXo10kKgt3YvM/lG5TxmlHtPXHpN3gQGjMnv99G2/UgqxdSnZgn5dugev/49klZYSOY7wBbIGwQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-arm64";
-        version = "11.0.0";
-        hash = "sha512-m+K+2uqcmGRUYCLuy3yhbPAEaggNQAn8nrYogADqf1MtnosytxLihutOeMZ5zSSSjvs9VhEyrbnfH5/VdAkcRQ==";
+        version = "11.0.1";
+        hash = "sha512-jP4y9xFvFG+frMEw/eiC5qUJ2l5aUo8fQHBrkgNkiNczIpFTRUt3D3QuU3iR4R1VQphd7EWIqHvwTgL+hKJbcQ==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "11.0.0";
-        hash = "sha512-VhPErZwrz0HgWuCiMfQ+1gI9QrvmPvIygyepgPrKRQwRUwpQhjxcTcB//5IBJ3y/NUSxKdDCAA6EYDq2Bk77Zw==";
+        version = "11.0.1";
+        hash = "sha512-Nk2OeA3MnLQw1u09EL5oiyDYGk10Ed1jhdIuWVDg2y3SHQcMNj42+ELwtyGhFMCXTr3XCVOClpUZiE8g4GZyzw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-x64";
-        version = "11.0.0";
-        hash = "sha512-ii0Rt6Vp8ZGrb6CdVU9BrSCWEB2AQzV51zvXS/PRVzS8Te2NcQ2WV7LFv/hn3mn9Oz3mLqnLLEK4pWX4LVWU/w==";
+        version = "11.0.1";
+        hash = "sha512-6/yVvLdrU9SJFW4hHDWb/WJsZFc4TIBuZT4VbsN2OcHJMaIRM/06/yeDLD4riVDufcl4tKN/vUgq6l91mNrvgg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "11.0.0";
-        hash = "sha512-q4K/FhMiozgVKxkxPeEb6TkotvLLEPdWXq+eZdDLlrqqVI5mkxI74dzlZEEvgxQTlXU83m1RRhqLZXkv0d1tgA==";
+        version = "11.0.1";
+        hash = "sha512-A64eoZrquFbzUXhZj6WmoCopECf2nvZAfZYUsLSzXsUQN3S1BkG5xNFlo5qOVDfevibtRJUXOIrDlI+X+yf6cg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0";
-        hash = "sha512-8p2Qbm5xYsRADvOtxU4e5LP4+v8gvTNvDOkxMDuxwIq1mjx2JRTCktS/8DqbP60zPfQBcp1Kb3r905bR9pIULA==";
+        version = "11.0.1";
+        hash = "sha512-0D7qm1k7FcPWBgaA5bEilQ1+S0mashfaanrhw5bo3Urceku3qrH1kF2kquJKm4L14qBxq00nrn2VwrbBKsZTsQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-x64";
-        version = "11.0.0";
-        hash = "sha512-MxG82z6ujq56k7s/doOp+/4XDQ6fIAwkeo3HDAcFXtIXwMViEgu0Wo/iGwiw0MZueNNlXHNFYgAJHXmx0KHfKA==";
+        version = "11.0.1";
+        hash = "sha512-2Sdnxpjjjve6vOcRG0GTeazGJgVXLGLAwZ7ptSwuDH8wHRIh5Gyqx/RaSqKgLM6VmPDVcQWx+lsjd0dPjXqeFQ==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-arm64";
-        version = "11.0.0";
-        hash = "sha512-Iza+D5nqohrXwN4jbYSrkA8EMMzdmvjH6qDKUSgubYQhbXGhwplzOlbKCOuqWxs/FuqQlHQbA4gkxKBajecbqg==";
+        version = "11.0.1";
+        hash = "sha512-KtrA7LKMIu6I/FDyVWSV9VCvfEBqf/sVujD/9M9ovvTo/MzSpYTS3X8Twr10fZ5I/MqzhsRW4Q1IaPkmrZUm/A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-arm64";
-        version = "11.0.0";
-        hash = "sha512-gT3WiR0ggF8wtTOG7IQNXcCUUA92Y8XKKSj721nRUN3wjuTiWrXa+BeaOT6oiFA5qAe9SWkD2bCnhTddbFgpAA==";
+        version = "11.0.1";
+        hash = "sha512-qM9Y+S9p8bVxpwVUX+9c2TLozO+CXoZwtfyJMJF0E9MaBtn/BOr9TfAug7IhpNKYutZGKQwCUBRFnNCYXqy/mA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-arm64";
-        version = "11.0.0";
-        hash = "sha512-AMtsb1rl/hpFfXVWujltjWVnBx9lBCxWOExGtvDwmQ5uEo+JBEqZiNrfxH1uTTgYWR6ul9DQnpCoIzolHUUaPg==";
+        version = "11.0.1";
+        hash = "sha512-neqoD+P7vARL5GLFWntG6M0E0vS5G2mDiqEa4dsqS8HAa36lDusddor7BUBmh7kYqKNYWuujIrE0b87ZpgEVgg==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0";
-        hash = "sha512-TV/2C3N2o5hXj5yJl81KJhI0C3tHVWSXx31ykLSE1ZY/MhzaMsrPNcStea3D1LMuNYI/wngUjQueJ/Xdr7yFHg==";
+        version = "11.0.1";
+        hash = "sha512-sgd6zF29Uy+mi4wiPU+jV8R/wu8zIQbkFxqkn18W+YijpUBgcLZRHnSwm0JMBo5Z0wyJqd++4DiD/h3CZ16t6Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-arm64";
-        version = "11.0.0";
-        hash = "sha512-GMxkSsYx3g2Lwc+i43chwdBIz5OXwwEBgPOBI3wh53pawGmdnPTJ1hHn5VQ1FocstZfs0UuagHum7qGwf6c+bg==";
+        version = "11.0.1";
+        hash = "sha512-n6/zLX2kEKNRCIIBPvhkeU49EJcnFduhavkuQ7QRdHuvUqzxZQ37yYKzxJmg+RdK4U/vkHlimkTdN+wPCpShNQ==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x64";
-        version = "11.0.0";
-        hash = "sha512-t2qPSpfKVtJLBkX0DoJIM8DZAUq15usgdiLT/ebh2yqOUpYDURzAiWHY/OG3IjePNiRIvfS+Us2QH3uKhEhZMQ==";
+        version = "11.0.1";
+        hash = "sha512-Lotd8/apE3qjbkdgRyw13TnHyAywFjFBeP4XP7IbOKuHHf2QV/GbIO9kS/32xkmQPazG8zo8byrz2ujf/5inbA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x64";
-        version = "11.0.0";
-        hash = "sha512-7Lo4roW0o2e3SlN2SkKRUvpYv2ibVid0vgNGFylLpGjNSwAwGR/Fe50uvqdtSF1TdKXMOut9P88Z3nTltRAL7g==";
+        version = "11.0.1";
+        hash = "sha512-/6II0JmwhmvrZANSajv+W8HmhJF5v5qMLTda9C5r1LlqhXsTQOE2uwq4huy3unq0Ajd0aNU4f69P2WHv542RJA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x64";
-        version = "11.0.0";
-        hash = "sha512-ZZQq6Upo0OyYCtNDsF/n4msWEOetdGlbPim6KMdKVQpJ+6pliMmVcw8sIIf7WJZhbc5FQAA9q9Xavs0I/RubSA==";
+        version = "11.0.1";
+        hash = "sha512-Bir5oUVW84E4sk1Z0EMTHeqXs2qlxw4NDk8mgr7poKXZkP45z33bK4rR5q+RG3HHL3XDjT18GfjhgWtYgZvVQQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0";
-        hash = "sha512-BGeYTES8YukhLCp9s9OdvFd1Tkou7lCZEL7TFLVXxM4UgyOiAUowWSbMG/yWuQWL7gB9R6LwpzXicANhDspzBw==";
+        version = "11.0.1";
+        hash = "sha512-xwgxiMEBx41aua6o743ti9Cq43Ep2Fx7cEik8JtSj3SUfQ2SIz46UPn2orVkZqrXKQ7hOa13wi3+VGrWk3dMDw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x64";
-        version = "11.0.0";
-        hash = "sha512-TxRXlVbdDsRJs2lvz6shwGv6PEJVPxRInv4vcvzrSl3DwZkW8OlQMN4a13nlmQPq8WIIeC03kBwY4XAi4tnAZA==";
+        version = "11.0.1";
+        hash = "sha512-K+K1Q6EI7IOUdSFPJM67S4M+4F18fgzgLvaX3LILmW+5s+mWz+XLKl6+Yamo+DyvZCSgNm/4U+p1lI1e914eCg==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x86";
-        version = "11.0.0";
-        hash = "sha512-9O/qEU4eo25ErNDwB3JhYuchjmDgFRvYYlBbkqujUOXcns1HUEI77YRyCNVW+sv4TKnJj/sr+FFB0gNPzF13Pg==";
+        version = "11.0.1";
+        hash = "sha512-/tVxlfRrsj4UTG94G1O3A8OreTRnWlPJZUEX8wNYORIW+GPGbDdSiakrMNkqqJJ7PO1VBVXIPn5GjaKpYZfrGQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x86";
-        version = "11.0.0";
-        hash = "sha512-no9c1EzoYHB4wIOZSTU0QGJOj02tFBt1f66ghlekAaAWWeXFA0dloUk/LYebqXLah0THIUEU/y4kBCm8LmYIVQ==";
+        version = "11.0.1";
+        hash = "sha512-R7jDwQujZMaohe+gAQOQVFox+Jr4uYMZxmkjeoIEQswTq2wmsJntD9dIyQR53rI6ieNUYbH3RP0hemp5ZdPo6A==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x86";
-        version = "11.0.0";
-        hash = "sha512-VLNkRFjOYefmoa4qOokVczTCIr3Q76us7nkYSLCKv4F28P6zO9apUhmRrjfFXiSb4XcvBSF5v/0dV+B9rJVsTg==";
+        version = "11.0.1";
+        hash = "sha512-7Sy+Z+d05oiw3xXf6Yj2FMuRfFiA1iks9CyTDe62O8NfpSGa4dT0rfWpvZJW8eLniTNuuhOk1gNgCuJg36nBKQ==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost";
-        version = "11.0.0";
-        hash = "sha512-OjtaWSW+3LxAxlsaCGNiJrfuiffvWzbRka661XjSwoIdeY1KpKnlJxfkXoZFc1Xih+hzVG/aCMgYOm7xKe2yPw==";
+        version = "11.0.1";
+        hash = "sha512-1CL2a2QP1/91KT6Uu9mF9IDW7Rf1ToQpEJo5tXHzcHLAxFLJEkouhiCHdA8OspIOCz1wfr6GNWWgNX7qLRd1ng==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x86";
-        version = "11.0.0";
-        hash = "sha512-ARpucuwr/Wyeme9rs+R7j4w+fu9E7gA8sEO5awiiC0Kvs0yagorS8D11nj7tB1LA3xQeW1U1si1X+BE8t+tdew==";
+        version = "11.0.1";
+        hash = "sha512-PKs6fos3sQqul+dkyI45EjXZP4T+WMcCOS01JGfeoOUvrFNBAx6DsXbIPQh13hQGGeMIgWmXG/tPrLUoPeByzA==";
       })
     ];
   };
 
 in
 rec {
-  release_11_0 = "11.0.0";
+  release_11_0 = "11.0.1";
 
   aspnetcore_11_0 = buildAspNetCore {
-    version = "11.0.0";
+    version = "11.0.1";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-linux-arm.tar.gz";
-        hash = "sha512-WjioFoxrJIIsd1XSgvz+uB1gKO1HWRK4ysEASZub3XWx7LYlBC7nI2CR0Oq1o3D43rMevuhOhH74Tl9b5NQA3g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.1/aspnetcore-runtime-11.0.1-linux-arm.tar.gz";
+        hash = "sha512-lGkT9vCA4aN31iBVB7ANJhA5hueE9GNt3Ez2izOHBe1Dd9gnpRXT7HR5AswHdbXJp7wU25Kiq9MGeMlVXA812g==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-linux-arm64.tar.gz";
-        hash = "sha512-EaYlxaFmJ8+zAXlWcPPuId60Cw0fFqykASUbO1qxAgXLXvhM2qJyWk5qmmJ+y57lgjGLdggVA5df7auITvfqSA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.1/aspnetcore-runtime-11.0.1-linux-arm64.tar.gz";
+        hash = "sha512-brMDIMLf7tkR8EIb3ebTO59q4bF28pa954kyMWZE+wnzI1+LCQkQ6W+UOFGjgIn/Ar7tf7iPW+C/+qFzQdulTA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-linux-x64.tar.gz";
-        hash = "sha512-T5TWWnxTS4LSUVPhx0DRqH2by8kYeTXWn7FPnd5fsoTmkwK94/4oGP+W6awMYtQ4Wqpo2Pbzy2ACqjnIWaJS8w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.1/aspnetcore-runtime-11.0.1-linux-x64.tar.gz";
+        hash = "sha512-3QIJJH1NBQLnKkGkvuhGbreODCaE2f4kfBy2QD2fbwH7KJFppm18tKwm8KyguIuYcgQni1utpiBmQ51VNLhR6Q==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-linux-musl-arm.tar.gz";
-        hash = "sha512-2Nt08XbC6dAHS173RpVl05/UBgOvJu9DQs1TndcDjsuFuwQuwgPdn6fGifN/lAIG4vi+/rzrdZO+H+w9YP1g6A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.1/aspnetcore-runtime-11.0.1-linux-musl-arm.tar.gz";
+        hash = "sha512-qKdWgOkMijkMZ57CKXOmImRMNj1XKXuyAwCTlQToAJwNp4EFMftgNRfX1NRhWZIyhd7QY1ZWENL8ZNLdftQWKA==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-linux-musl-arm64.tar.gz";
-        hash = "sha512-EWPvcPxSGR3omNZMMYOhhdLtDtRP1htRKie482dPLHtzPaWOl+lJE1tMcr1zd5nnmwGQEa1JqAbZcL55OJ5jAQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.1/aspnetcore-runtime-11.0.1-linux-musl-arm64.tar.gz";
+        hash = "sha512-2PWtXoY//fr6RX77aO3sCXCVdcdTQDF9O0xOOOBSQ/J8tA7atPlJq8K8nyvD+PmzumzjgjrJaxOopovFlqKzyg==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-linux-musl-x64.tar.gz";
-        hash = "sha512-Y98nxto8bg2V5XW5sXxlXkuSsGvsHsyZkiA1AdKfb5xyWK9LMb4KqpZZscfQ7P87OT+pyAtb//vfnQuVpigP6w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.1/aspnetcore-runtime-11.0.1-linux-musl-x64.tar.gz";
+        hash = "sha512-PZZgzAAfgQq5NpzbjaG4GEk4RohcGPtwNm3BL+/63aRo74hDQxq3EjGSYXWR8LvSQM61WyJ4g5GvyMHW3LXAbw==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-osx-arm64.tar.gz";
-        hash = "sha512-YC0BTRu8YnfUr8kqau4RwuqRdzlmmL6RuwHMuwQMqgq+jAaQuSq6vrCdZ6DrYgHCfiBq4kJRp3siyu7CcwyVbw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.1/aspnetcore-runtime-11.0.1-osx-arm64.tar.gz";
+        hash = "sha512-1jT2v9Ic8p1oLZSzH0YfxoVpfIOUC+dk1dN91ntIy6EYvD3A0JNFwwj/cqanjAzR6rsyZMfpj1mQ4UriOgca1g==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-osx-x64.tar.gz";
-        hash = "sha512-zWNOAeqnJ1I+7JEzcGaDESGqtKoly+rTEab8C6A+o00hOLHYADgYO2xYRtNjk2Jr/6Xqa4hSabcrTBEKU6+U1w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.1/aspnetcore-runtime-11.0.1-osx-x64.tar.gz";
+        hash = "sha512-/PZaYmOxzJgZQ+3qFOaJyHnyUYwdBkA0RNM5CqYjGXjSiuBd5b64tYFEjwOt1am4AUAHQJc3FO85cLH6zZmZLA==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-win-arm64.tar.gz";
-        hash = "sha512-FEgVl/NN625KG0rlF1z4wpDugm6X9JSkSPsA9q2R53ZbOsgwHiCPBSeiPNVRzL3L5sP0s3V0FQ08S/c67RvNvw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.1/aspnetcore-runtime-11.0.1-win-arm64.tar.gz";
+        hash = "sha512-BidaItNOByKEHXHDn4wYgEd5kGeay+sAnkn5zF/+IIxH2mh2pL+AknBaEv7ae6Fs3NHMB9W0m8qG7JpiDdzFJw==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-win-x64.tar.gz";
-        hash = "sha512-TGH5DnQ47jcC7/GBUiMB/rYRPwkNokRwxWpu5n4hSCSWyjdM8UqCi77XyJF4RZYJsDEJfMVFT8qCgd8jAVjl0g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.1/aspnetcore-runtime-11.0.1-win-x64.tar.gz";
+        hash = "sha512-86Em/MNTDxA5ivRL6ISYmStCKsm8pceXFuOszSbZPLbM+oRI0ntXfy80zhyFjOcoLMzSaXRaviZ6JCIgBBFdEg==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.0/aspnetcore-runtime-11.0.0-win-x86.tar.gz";
-        hash = "sha512-NY/l54dnbAM8q+LG4ohUX5lkBUeo9p+/doQTwoBCDMBCqVgfh2oqh06z12ElKX/V/Q2jCbTU/Fu3HmNfqZq4yw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/11.0.1/aspnetcore-runtime-11.0.1-win-x86.tar.gz";
+        hash = "sha512-2GzDUnxsjoVf1z4ETgqvaL7V3RUsZoorAKfh142ygvBCeKoQ9RmE49gPX2Y0Uvizj//HDADD68k2lmTavEkrKQ==";
       };
     };
   };
 
   runtime_11_0 = buildNetRuntime {
-    version = "11.0.0";
+    version = "11.0.1";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-linux-arm.tar.gz";
-        hash = "sha512-SFeo8sTsLyE4GRaSOyxqDpTWmtA4Cr/5pT9/magLUqALKiQ4yGUAsnVRBHIzsdQWraherSW5Y3yA6bgiJ0AI7g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.1/dotnet-runtime-11.0.1-linux-arm.tar.gz";
+        hash = "sha512-2RjtbokcHY+uPEM0Ca4hNuQEUThwV/qWz3Jbd8E7xF1UtPO/8SQ6sMb41q+0FI7i4SvF2sJM6QTwrnHhtGjyRw==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-linux-arm64.tar.gz";
-        hash = "sha512-tiTmR8cuj2Kg0YaqlqrRsRNzLow58BC+b5XsAm/rJjMYfjPyTDr1Fo2qodm0uwu5w5b20XLRhmC5Zzu1B/qfRQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.1/dotnet-runtime-11.0.1-linux-arm64.tar.gz";
+        hash = "sha512-pfse09hBD1jhvHYSkg20wmvnmeOQgoOnEhihfXgt4WUtb1XaLkFiCGGOX1YBJujt9LIpgIdSJsRt9RsqFk1tlQ==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-linux-x64.tar.gz";
-        hash = "sha512-0IRuetSmsH/j+3wDOjgeaTjsFq++C390VP8vm1gkfLvDV1jMeFr0JDhcRXLIAQYMvWVqgi72JPSQfTzBChaggA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.1/dotnet-runtime-11.0.1-linux-x64.tar.gz";
+        hash = "sha512-n6uaWFyvO2czhgNAPpunZvqIbaUbG/bdtz+rGk1DXe++6Z92BAX8k/bI+CSpHJ4PLVHYyWXbAy6zd555I8WufQ==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-linux-musl-arm.tar.gz";
-        hash = "sha512-28oF4CpsIGyT0C/nrLbKn4Alqsyj0XsTg/JdwYt6PAnMLCEF0L6StqESc6W7Nw/21Wyuyl3ggF0SolH0pEiVyg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.1/dotnet-runtime-11.0.1-linux-musl-arm.tar.gz";
+        hash = "sha512-qK1YgNwMEdI/hDARldd2Ov+otIBLll61dNmwZp3DZTA9VexPVPWVMTK8EMOjwRqnaoOxfrJja3Q8Ytc3E3KbBQ==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-linux-musl-arm64.tar.gz";
-        hash = "sha512-ezLVPuHJgHj3HnO1EDMq7KenC5dPONkyAYV7qLiHDg0XXx0gaxXN4D/RReEwvPhufFdJ5n7+wg/2LeATIRn34w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.1/dotnet-runtime-11.0.1-linux-musl-arm64.tar.gz";
+        hash = "sha512-Y5IJS77oMIQBz9UjpQ67kObcFymtHliuMKmPENcmoSzGK5/odQgFsYe0qgBdLEy0gnCyii4CIMOhnLzzSm9nIQ==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-linux-musl-x64.tar.gz";
-        hash = "sha512-heHShhBxmkQRn/cGuwnxdIc4CkfW0EAK2tcoiLos71XoDiVm0VsoEq9ELs3kadBdJy4V3tBNUV9ii0ClNFx4VA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.1/dotnet-runtime-11.0.1-linux-musl-x64.tar.gz";
+        hash = "sha512-dhkd0hl+1XyyNw9qR3Hk3wcQV8fpmrpiZkGaGq9+pmQzk0WNEWzHqNJ+ovKZVDLTWt4F1zq9G0+645lNKExpIA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-osx-arm64.tar.gz";
-        hash = "sha512-HgmUPA/FgOR4FyaptyZLNeUFLHgSlhmxArKVlS9qh+GAXc6Fhk7aDdkTqzjaR2SbqWqAQ6Y43AvpeWhepvzHLQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.1/dotnet-runtime-11.0.1-osx-arm64.tar.gz";
+        hash = "sha512-6jujgdMxPvh/3Mjvv98q1fReDf7B0z5qeal4DQo/MAcXyPWKLY1bpv4c44R8M6eHQLmTdTRwpQWJXN/sswxpWg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-osx-x64.tar.gz";
-        hash = "sha512-HlzCyoSZG1NyBRdAgjNq2UHhYS6j8WMZOtZ66UzyF1LPWQOdkiXPF0gWXk/rlclTWQC795EIFEvmEE3xROyl6A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.1/dotnet-runtime-11.0.1-osx-x64.tar.gz";
+        hash = "sha512-n5UQC3Zm0nCapLqzdGbTXhn7QVuha6z19abGpaQGyfBi4hlfWOtH36VD8Lftuq/0f4wFdVvZOfUJhbI38NfQ6w==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-win-arm64.tar.gz";
-        hash = "sha512-iOLC3AIXzxwLY5qRt+9//ixHxCNuyGgF8FB/1bh3c5m6CVoTLxSTOjZSpD7GnovcJtmtqMUjljtj66xOUJOgBg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.1/dotnet-runtime-11.0.1-win-arm64.tar.gz";
+        hash = "sha512-fwqDXajYVo7u5dooF6XbAHTk12agA83sN1IPhXfFZH5BB4QocXdjfGhbm5n/WRdkvXrfW9DfXA6eDGTV1MsJ5g==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-win-x64.tar.gz";
-        hash = "sha512-FpdLf6y0FkOGeFqyR/yDI1olDnyXFo6vj0aquxiE1Km50jwLRCTn9HZJhSNw2jb5nOKXSGL254PF3ve4gI1k7A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.1/dotnet-runtime-11.0.1-win-x64.tar.gz";
+        hash = "sha512-37z/FsAHPwUAKQEtuz6kxiqyvA9Q6uuKCY+nyZSlFNZQ8KiGvsrYGfVuKBZWQ7N4xL0WJa+2ilxhSwcbrq27iA==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.0/dotnet-runtime-11.0.0-win-x86.tar.gz";
-        hash = "sha512-ioSjT63JVPihYrmDcXFXrWfafwF17wTZXv1nNaVnqkaIA/iZ8f7rl2HKRrfvTiVfD7hD06qeclyV5LJT3upC1g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/11.0.1/dotnet-runtime-11.0.1-win-x86.tar.gz";
+        hash = "sha512-TPCngPrgjif+QsRR4kuG2wGwKQ15wdDXyhpUOkHABBq46STwfbyS+niUx21s0+fTqhaJqDTJG+xoYGK5+PbvmQ==";
       };
     };
   };
 
   sdk_11_0_1xx = buildNetSdk {
-    version = "11.0.100";
+    version = "11.0.101";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-linux-arm.tar.gz";
-        hash = "sha512-KDDlzM8VKisqcmWA8dmXmbAbpBN5jzYu7K6hzQoQU12m9aaLNHfbiXJWTmP3+tNQu5QLo0UEH9A36abg4PlDUQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.101/dotnet-sdk-11.0.101-linux-arm.tar.gz";
+        hash = "sha512-6DMkBF78BVdR2XWA5daY/rlU68jvDCtHST8piCAIgcEfXVx3y6FliceNEIkhLkjXvogho+cohvnyVhCc4BCInQ==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-linux-arm64.tar.gz";
-        hash = "sha512-z6JIuxN3YG6GhgL7W01m+ha3VGFWWTk30ZgvfyFC5t7XbXHEom79q5n4fEarQMPGcqsbV+9/olRJ7+WxQKVa9A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.101/dotnet-sdk-11.0.101-linux-arm64.tar.gz";
+        hash = "sha512-y40jUs1yns/b933w9PzTUwSRO/SmrURsB6g7iBkKUeyVpkM3LeylHl1a4kp+U580fa77f4s6INr3yE19aEfefg==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-linux-x64.tar.gz";
-        hash = "sha512-G+ycyi7GibHoAkW4TytTyUQdGqbazPLOsnSQdov/qVlU+lhb0nXe8xBp2HTVQ9m6nmWR/preLb2fNOxcD9AFDA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.101/dotnet-sdk-11.0.101-linux-x64.tar.gz";
+        hash = "sha512-KVwO+EArxEVXr8o+xQKq5c/w/TsDEeOqYXsVsE1TRr7AOQEsEJ/CfxFqtNsrlvOvCEbXKzjfxf19GqLA/C1sBg==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-linux-musl-arm.tar.gz";
-        hash = "sha512-NZT4C+XcG3bvZTYEywBZbqSqoZiLza2xPjaPU08t6Jl8rTSsM72dz/ZzZFjLbynblE3tPIFA2fYpVEoj6eMt2A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.101/dotnet-sdk-11.0.101-linux-musl-arm.tar.gz";
+        hash = "sha512-NlvIHb0ssSWKf92kydTQUfdyR4Le5CnEat1pGCJWSjJ0ASeCPOmkbRQHHQEus4AFoohsU/oU7pY86ENzT5+x8Q==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-linux-musl-arm64.tar.gz";
-        hash = "sha512-/+jfJ6h60avjkzOuliXVO/1BsZM99k2W55Vy3J50F2N5rCQZ+YnjK1QRe/hNsewTqI91e62Hh9wRJQGzpjFNsw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.101/dotnet-sdk-11.0.101-linux-musl-arm64.tar.gz";
+        hash = "sha512-nx4zztoaTWPXAtoXHhxNsfv6qifwYD0tRrr1ZEVe/YZIBtLl3GN2U/RMH+PpFC4l/yTDDzqBG0C6QyTgEjmR3w==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-linux-musl-x64.tar.gz";
-        hash = "sha512-ttBC1L16mjX2NkjjPh0LOTeNWb1IjTBrkob2o+SP9gW0vQiQLj5N0jrkiccSLStdGBB3VYEkpj6Yw7A6VrJNIQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.101/dotnet-sdk-11.0.101-linux-musl-x64.tar.gz";
+        hash = "sha512-iu2OydVk15azulLJGslk6Et3tiyrVnnkOWycVMUde8OdFDwNhDWDgzM3I5C/+bGwBGAXEkdY+ZCbXzXqyMu/cA==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-osx-arm64.tar.gz";
-        hash = "sha512-bIl44KjySgS2mlOf4p7fDGjjJH5G4kr7SSDuR54s4SVrF/3wYm+INbnHQ3hMCLQOyyWr3Y3Un8mdBA2vHdtN4g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.101/dotnet-sdk-11.0.101-osx-arm64.tar.gz";
+        hash = "sha512-FxV/VjB98GiPbJ/A0e95BCiLfGG2GgXHzQRgVqoiumQhq0svjdmtW6unpCkugPSpLg8CjGxXti1oU9KFtf370Q==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-osx-x64.tar.gz";
-        hash = "sha512-jpyINcTR7Y4wRfGgDlgxsCj7CQFh0ay+tuiyaILLeD/xirBPR4E0v1G1OPK+y7+ZlzfBjxfFaO83+5SpGgPWpQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.101/dotnet-sdk-11.0.101-osx-x64.tar.gz";
+        hash = "sha512-DMKtBOH2exfygMnLW3uze68xD5IkbuTxk3gElz8sK4gKQZild3MxyDzVZSIwI9n4LEQL/ZTbWZzsnXUG9hJj6A==";
       };
       win-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-win-arm64.tar.gz";
-        hash = "sha512-SUzOHXWKOn4o8gFAWNZ+BfhBcd+tOfZIEDCYlkRoxccnNugm6IEFBW9bJrq8wcq9HRRR39qRq6TwnG1FpuarnA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.101/dotnet-sdk-11.0.101-win-arm64.tar.gz";
+        hash = "sha512-S9XMR3jLTx+bDj+wyaSeb/KRLnTkO0ZkZTUt5ie1ILeKuAVIAmOd5+k8gI0Q1W0bSX7HzgHrPhbVov6RagjKOg==";
       };
       win-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-win-x64.tar.gz";
-        hash = "sha512-m+7yiZjFDqoBH0JB/3HIxFDHaoVW7aCE0fmFfePWtdmxNhRKPhqYufmz4eL+ULBv/0wvO0Egh4CoAECIWQhFkQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.101/dotnet-sdk-11.0.101-win-x64.tar.gz";
+        hash = "sha512-QvM9A9gRDtU4v5XkB53TwiMMzWv0V++Xrrcuv1VpBRsCWxi+vp8T5NwEvXkctIB4EwG9+IJ0ykABft1XoowqIg==";
       };
       win-x86 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.100/dotnet-sdk-11.0.100-win-x86.tar.gz";
-        hash = "sha512-X4+zKm8QxVUi7N4Qy6DkOEaAB6IP+ebXe93q4IswX6MwEACA5FN2hRW4vSHtWAXlsCbJGDiNVykFKHgfkfHmvg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/11.0.101/dotnet-sdk-11.0.101-win-x86.tar.gz";
+        hash = "sha512-v91aq7jOf9iLKuMv9FNh/uxBSnMGlgTzHeXW7f9z2AT3Ku7wX/FMN89mPV97BwHTuQTfUrktHrU0HUqViPqC3g==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
