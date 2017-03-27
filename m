From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitmap fonts renamed with FreeType 2.7 update
Date: Mon, 27 Mar 2017 14:50:16 +0000
Message-ID: <24377.c289477378@nixpkgs.nixlore.dev>
In-Reply-To: <24377@nixpkgs.nixlore.dev>
References: <24377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24377#issuecomment-289477378
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has changed indeed. The name is now `Gohu GohuFont`:
```
$ fc-list | grep gohu
/nix/store/fl5g3p2xh0rl283348mnqgapjg4gk749-gohufont-2.0/share/fonts/misc/gohufont-11.pcf.gz: Gohu GohuFont:style=Regular
/nix/store/fl5g3p2xh0rl283348mnqgapjg4gk749-gohufont-2.0/share/fonts/misc/gohufont-uni-11.pcf.gz: Gohu GohuFont:style=Regular
/nix/store/fl5g3p2xh0rl283348mnqgapjg4gk749-gohufont-2.0/share/fonts/misc/gohufont-uni-14.pcf.gz: Gohu GohuFont:style=Regular
/nix/store/fl5g3p2xh0rl283348mnqgapjg4gk749-gohufont-2.0/share/fonts/misc/gohufont-uni-11b.pcf.gz: Gohu GohuFont:style=Bold
/nix/store/fl5g3p2xh0rl283348mnqgapjg4gk749-gohufont-2.0/share/fonts/misc/gohufont-uni-14b.pcf.gz: Gohu GohuFont:style=Bold
/nix/store/fl5g3p2xh0rl283348mnqgapjg4gk749-gohufont-2.0/share/fonts/misc/gohufont-11b.pcf.gz: Gohu GohuFont:style=Bold
/nix/store/fl5g3p2xh0rl283348mnqgapjg4gk749-gohufont-2.0/share/fonts/misc/gohufont-14b.pcf.gz: Gohu GohuFont:style=Bold
/nix/store/fl5g3p2xh0rl283348mnqgapjg4gk749-gohufont-2.0/share/fonts/misc/gohufont-14.pcf.gz: Gohu GohuFont:style=Regular
```
