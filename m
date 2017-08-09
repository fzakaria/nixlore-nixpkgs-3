From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.54.1 -> 7.55.0
Date: Wed, 09 Aug 2017 15:52:41 +0000
Message-ID: <28073.c321298124@nixpkgs.nixlore.dev>
In-Reply-To: <28073@nixpkgs.nixlore.dev>
References: <28073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28073#issuecomment-321298124
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes three security holes so should have security label.
https://curl.haxx.se/docs/adv_20170809A.html (CVE-2017-1000101)
https://curl.haxx.se/docs/adv_20170809B.html (CVE-2017-1000100)
https://curl.haxx.se/docs/adv_20170809C.html (CVE-2017-1000099)

Should also have mass-rebuild label.
