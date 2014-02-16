From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: Enable make check
Date: Sun, 16 Feb 2014 19:03:17 +0000
Message-ID: <1753.c35207052@nixpkgs.nixlore.dev>
In-Reply-To: <1753@nixpkgs.nixlore.dev>
References: <1753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1753#issuecomment-35207052
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only found an hackish way with XFAIL_TEST and it would skip the whole mappedfile test. I preferred to provide a patch upstream and include it in the nix expr: https://bugzilla.gnome.org/show_bug.cgi?id=724412#c2
After that, other tests are failing, so I'd better work on the rest of the tests :-)
