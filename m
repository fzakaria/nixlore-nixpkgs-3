From: "mboisson" <mboisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC/GFortran compiled without fPIC
Date: Tue, 28 Feb 2017 20:01:16 +0000
Message-ID: <23025.c283145907@nixpkgs.nixlore.dev>
In-Reply-To: <23025@nixpkgs.nixlore.dev>
References: <23025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23025#issuecomment-283145907
X-GitHub-Login: mboisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this had to do with harderning flags in GCC. Once we disabled the hardening flags, it compiled fine.
