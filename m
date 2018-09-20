From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Grafana: secrets outside of the nix store + smtp
Date: Thu, 20 Sep 2018 22:09:30 +0000
Message-ID: <47070.c423350299@nixpkgs.nixlore.dev>
In-Reply-To: <47070@nixpkgs.nixlore.dev>
References: <47070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47070#issuecomment-423350299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47070&attempt_id=14364f91-fb84-433c-941a-52904e1fecad)

Attempted: tests.grafana

Partial log (click to expand)
```
cp: error writing 'source/Websites/webkit.org/wp-content/themes/webkit/sitemap.php': No space left on device
cp: error writing 'source/Websites/webkit.org/wp-content/themes/webkit/status.php': No space left on device
cp: error writing 'source/Websites/webkit.org/wp-content/themes/webkit/style.css': No space left on device
cp: error writing 'source/Websites/webkit.org/wp-content/themes/webkit/team.php': No space left on device
cp: error writing 'source/Websites/webkit.org/wp-content/themes/webkit/widgets/icon.php': No space left on device
cp: error writing 'source/Websites/webkit.org/wp-content/themes/webkit/widgets/page.php': No space left on device
cp: error writing 'source/Websites/webkit.org/wp-content/themes/webkit/widgets/post.php': No space left on device
cp: error writing 'source/Websites/webkit.org/wp-content/themes/webkit/widgets/twitter.php': No space left on device
do not know how to unpack source archive /nix/store/i6srhibrvs968jx2vbkkpry587xgqcs6-source
error: unexpected end-of-file
```
