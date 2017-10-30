From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clementineFree segfaults
Date: Mon, 30 Oct 2017 16:14:27 +0000
Message-ID: <30894.c340496702@nixpkgs.nixlore.dev>
In-Reply-To: <30894@nixpkgs.nixlore.dev>
References: <30894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30894#issuecomment-340496702
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i added nixos 17.09 to my channels, updated and installed clementineFree.

```
17:08:46.627 ERROR unknown                          JSonScanner::yylex - error while reading from io device  
17:08:46.627 ERROR unknown                          json_parser - syntax error found,  forcing abort, Line 1 Column 1  

(clementine:11447): GStreamer-CRITICAL **: gst_object_unref: assertion 'object != NULL' failed
Segmentation fault
```

Does it work on your machine?
