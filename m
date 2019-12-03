From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] poppler: 0.81.0 -> 0.83.0
Date: Tue, 03 Dec 2019 13:56:48 +0000
Message-ID: <74558.c561178646@nixpkgs.nixlore.dev>
In-Reply-To: <74558@nixpkgs.nixlore.dev>
References: <74558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74558#issuecomment-561178646
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, added the patches.

Let’s wait for https://gitlab.com/inkscape/inkscape/merge_requests/1092 to be merged so we can drop that hack:

https://github.com/NixOS/nixpkgs/blob/56772fb08dc47967180f7ba81235399f716e3883/pkgs/applications/graphics/inkscape/default.nix#L37-L40

Then it should be good to go.
