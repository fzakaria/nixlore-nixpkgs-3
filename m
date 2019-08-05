From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.43.0 -> 1.44.5
Date: Mon, 05 Aug 2019 13:34:00 +0000
Message-ID: <65670.c518236152@nixpkgs.nixlore.dev>
In-Reply-To: <65670@nixpkgs.nixlore.dev>
References: <65670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65670#issuecomment-518236152
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar fails even with harfbuzz included.

```pango-font.cc:99:42: error: invalid conversion from 'gpointer {aka void*}' to 'FT_Face {aka FT_FaceRec_*}' [-fpermissive]```
