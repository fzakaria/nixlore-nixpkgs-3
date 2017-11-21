From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dotty in conflict with Scala
Date: Tue, 21 Nov 2017 19:06:45 +0000
Message-ID: <31858.c346128936@nixpkgs.nixlore.dev>
In-Reply-To: <31858@nixpkgs.nixlore.dev>
References: <31858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31858#issuecomment-346128936
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. With Nix one typically does not install compilers into a profile, but instead writes Nix expressions
2. Are all the files that are present in the store path also needed in the profile? If not, one could e.g. create a derivation that symlinks `/bin` and you could then install that derivation in your profile.
