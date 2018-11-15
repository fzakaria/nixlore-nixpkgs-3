From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix help2man.postInstall syntax error under cygwin.
Date: Thu, 15 Nov 2018 16:06:18 +0000
Message-ID: <49836.c439093629@nixpkgs.nixlore.dev>
In-Reply-To: <49836@nixpkgs.nixlore.dev>
References: <49836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49836#issuecomment-439093629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49836&attempt_id=3e9782e0-5b40-4fc6-a036-77d280340a17)

Attempted: help2man

Partial log (click to expand)
```
these paths will be fetched (0.14 MiB download, 0.50 MiB unpacked):
  /nix/store/2lyf9zca1yyi8g3w9a9xsw48lvc50rh7-help2man-1.47.7
  /nix/store/qp9y16pj7xgxxf7amf251k0n7b131s9n-perl5.28.0-gettext-1.07
copying path '/nix/store/qp9y16pj7xgxxf7amf251k0n7b131s9n-perl5.28.0-gettext-1.07' from 'https://cache.nixos.org'...
copying path '/nix/store/2lyf9zca1yyi8g3w9a9xsw48lvc50rh7-help2man-1.47.7' from 'https://cache.nixos.org'...
/nix/store/2lyf9zca1yyi8g3w9a9xsw48lvc50rh7-help2man-1.47.7
```
