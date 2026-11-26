From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] heroic-unwrapped: 2.22.4 -> 3.0.0-beta.3, add Darwin support
Date: Thu, 26 Nov 2026 05:35:01 +0000
Message-ID: <593389.c7183618041@nixpkgs.nixlore.dev>
In-Reply-To: <593389@nixpkgs.nixlore.dev>
References: <593389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593389#issuecomment-7183618041
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126053501.veg-VCzPG5EQuqO_gAuhNsMUF9WmCcu4ZAMWHIN8Xxw@z>

Tested on x86_64-linux and everything looks good, I will test it again when ready for review. One thing I noticed is that two of the patches probably could be upstreamed as well: the fix-notification-name and the disable-update-check as an opt-in build-time option since upstream intentionally keeps the update notice for distro packages
