From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freerdp: 20160909 -> 20170201 and rename freerdpStable to freerdp_legacy
Date: Sun, 05 Feb 2017 01:42:36 +0000
Message-ID: <22432.c277491323@nixpkgs.nixlore.dev>
In-Reply-To: <22432@nixpkgs.nixlore.dev>
References: <22432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22432#issuecomment-277491323
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have tagged this differently admittedly. 

We need weston 2.0 (currently only an alpha release) for support with this version. I will continue to carry this version as I don't need weston and we then can look at actually merging this when it is available.

Alternatively, we remove ```freerdpStable``` from the global namespace and make it local to weston. Nobody should really be using it directly.

Any thoughts?

FYI, the weston 2 alpha compiles just nicely against this version.
