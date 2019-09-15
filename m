From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mupdf: 1.14.0 -> 1.16.1
Date: Sun, 15 Sep 2019 18:31:27 +0000
Message-ID: <68506.c531588495@nixpkgs.nixlore.dev>
In-Reply-To: <68506@nixpkgs.nixlore.dev>
References: <68506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68506#issuecomment-531588495
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's release notes are somewhat incomplete, but 1.15 and 1.16 fix some CVEs, so this should be backported to 19.03/19.09:

https://www.cvedetails.com/vulnerability-list/vendor_id-10846/product_id-20840/Artifex-Mupdf.html

See also:

https://github.com/NixOS/nixpkgs/issues/57163
https://github.com/NixOS/nixpkgs/issues/68572
