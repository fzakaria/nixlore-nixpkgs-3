From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google earth package is limited to only i686 at all-packages.nix (but the expression appears to support x86-64)
Date: Thu, 19 Apr 2018 19:47:30 +0000
Message-ID: <29832.c382858731@nixpkgs.nixlore.dev>
In-Reply-To: <29832@nixpkgs.nixlore.dev>
References: <29832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29832#issuecomment-382858731
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are misunderstanding what "callPackage_i686" does. It just tells Nixpkgs to pull in dependencies from i686 (but it should work still on x86_64). This is fairly common to have to do with nonfree software binaries.
