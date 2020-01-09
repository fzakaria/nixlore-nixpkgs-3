From: "ahesford" <ahesford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_gnupg: init at unstable-2019-10-25
Date: Thu, 09 Jan 2020 04:22:39 +0000
Message-ID: <75064.c572378525@nixpkgs.nixlore.dev>
In-Reply-To: <75064@nixpkgs.nixlore.dev>
References: <75064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75064#issuecomment-572378525
X-GitHub-Login: ahesford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't see this before submitting my own PR [#77002 ](https://github.com/NixOS/nixpkgs/pull/77002) to do the same thing. In addition to a new package, my contribution modifies the NixOS pam.nix module to properly incorporate pam_gnupg.so into the service files; otherwise, the package will not be usable to unlock GPG keys.
