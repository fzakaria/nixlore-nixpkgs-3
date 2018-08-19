From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.TextBibTeX: fix build on Darwin
Date: Sun, 19 Aug 2018 21:59:28 +0000
Message-ID: <45327.c414158959@nixpkgs.nixlore.dev>
In-Reply-To: <45327@nixpkgs.nixlore.dev>
References: <45327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45327#issuecomment-414158959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45327&attempt_id=4fa1e4a8-e3d7-4bba-8091-8d9a28da9947)

Attempted: biber

The following builds were skipped because they don't evaluate on x86_64-linux: perlPackages.TextBibTex

Partial log (click to expand)
```
copying path '/nix/store/6cl71f962ynii5pg2wpcy47i21b0xkqm-perl5.28.0-XML-LibXML-2.0132' from 'https://cache.nixos.org'...
copying path '/nix/store/zbp6rhr9k5bjxdxjxm85xmd761kf05ca-perl5.28.0-DateTime-Locale-1.22' from 'https://cache.nixos.org'...
copying path '/nix/store/5bqqg60rn8cpjfbpmmnl3fdpb6n4a57d-perl5.28.0-DateTime-TimeZone-2.19' from 'https://cache.nixos.org'...
copying path '/nix/store/rilk6nsvr4s41kvrxdmw78cb6hlrpdaj-perl5.28.0-XML-LibXML-Simple-0.99' from 'https://cache.nixos.org'...
copying path '/nix/store/52ccq6plyg4fbqwrj2qy39pzlgzqjj3z-perl5.28.0-XML-LibXSLT-1.96' from 'https://cache.nixos.org'...
copying path '/nix/store/fb113ix8djf6i62j53yprb5vb5ch1n51-perl5.28.0-DateTime-1.49' from 'https://cache.nixos.org'...
copying path '/nix/store/48036g8yjwjqxbp40c4xw03ki0gp8dl1-perl5.28.0-DateTime-Format-Strptime-1.75' from 'https://cache.nixos.org'...
copying path '/nix/store/h9hrfpydlvfkkr8rjyyda5pc9bapkdv3-perl5.28.0-DateTime-Format-Builder-0.81' from 'https://cache.nixos.org'...
copying path '/nix/store/zhgsln80ayvq0aw0ahf8s5fxdxsfk0i6-perl5.28.0-biber-2.7' from 'https://cache.nixos.org'...
/nix/store/zhgsln80ayvq0aw0ahf8s5fxdxsfk0i6-perl5.28.0-biber-2.7
```
