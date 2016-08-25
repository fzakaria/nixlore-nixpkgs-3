From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading to NixOS 16.03.1241.5c40862 fails on texlive-cyrillic-2015 (wrong sha1 hash)
Date: Thu, 25 Aug 2016 07:53:16 +0000
Message-ID: <17907.c242308138@nixpkgs.nixlore.dev>
In-Reply-To: <17907@nixpkgs.nixlore.dev>
References: <17907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17907#issuecomment-242308138
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think so. The hash changed upstream, so if we change it in Nixpkgs, too, then we should be fine.
