From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: each output should hav a wrapped `GST_PLUGIN_SYSTEM_PATH_1_0`
Date: Tue, 24 Apr 2018 21:38:16 +0000
Message-ID: <39439.c384088483@nixpkgs.nixlore.dev>
In-Reply-To: <39439@nixpkgs.nixlore.dev>
References: <39439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39439#issuecomment-384088483
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's odd, I get the same issue as on `master`:

```
23:37:09.075 WARN  unknown                          libpng warning: iCCP: known incorrect sRGB profile 
23:37:09.118 WARN  unknown                          QPainter::begin: Paint device returned engine == 0, type: 2 
23:37:09.485 ERROR unknown                          JSonScanner::yylex - error while reading from io device  
23:37:09.485 ERROR unknown                          json_parser - syntax error found,  forcing abort, Line 1 Column 1  
```
