From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin 8.5.4 no longer available from mirrors
Date: Tue, 17 Sep 2019 12:22:08 +0000
Message-ID: <68546.c532196299@nixpkgs.nixlore.dev>
In-Reply-To: <68546@nixpkgs.nixlore.dev>
References: <68546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68546#issuecomment-532196299
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not that my opinion counts for much but I was pondering; what if we added a new package that used the archive in addition to what we have now and also be vigilant with updates. The failing builds of the existing one would be canaries that the archive package needs updating, in case of lack of vigilance. That way users can always have *a* tor-browser (even if slightly older), which is still better than no tor-browser. $0.02
