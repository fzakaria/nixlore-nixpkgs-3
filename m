From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading to NixOS 16.03.1241.5c40862 fails on texlive-cyrillic-2015 (wrong sha1 hash)
Date: Thu, 25 Aug 2016 07:00:09 +0000
Message-ID: <17907.c242297854@nixpkgs.nixlore.dev>
In-Reply-To: <17907@nixpkgs.nixlore.dev>
References: <17907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17907#issuecomment-242297854
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this could simply be solved by updating the corresponding hash in `pkgs/tools/typesetting/tex/texlive-new/fixedHashes.nix`. @peti is this the way to go here? If so, I'll see if I can make the corresponding changes, test and file a pull request. (Sounds like a nice exercise to get some hands-on experience in NixOS dev.)
