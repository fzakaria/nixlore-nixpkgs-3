From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freerdp: 20160909 -> 20170201 and rename freerdpStable to freerdp_legacy
Date: Sun, 05 Feb 2017 02:21:55 +0000
Message-ID: <22432.c277492740@nixpkgs.nixlore.dev>
In-Reply-To: <22432@nixpkgs.nixlore.dev>
References: <22432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22432#issuecomment-277492740
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having some around called "xxxStable" when it very much isn't so just irks me.

Another option is to simply build weston 1.12 without the rdp compositor. Shipping software with CVEs is not exactly great. http://www.cvedetails.com/vulnerability-list/vendor_id-13032/product_id-26789/Freerdp-Project-Freerdp.html
