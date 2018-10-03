From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest doesn't find xdist
Date: Wed, 03 Oct 2018 12:52:04 +0000
Message-ID: <45060.c426626024@nixpkgs.nixlore.dev>
In-Reply-To: <45060@nixpkgs.nixlore.dev>
References: <45060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45060#issuecomment-426626024
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a similar issue, but without Nix, and encountered the following which may apply here as well:
https://stackoverflow.com/questions/37058544/how-to-register-entry-points-for-network-python-package-installs

---

In my case the issue was that I purged the dist-info folders. Those are however needed as they store entry point information.
