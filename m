From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: decorator: fix Python 2 build
Date: Tue, 18 Feb 2020 17:22:46 +0000
Message-ID: <80435.c587576321@nixpkgs.nixlore.dev>
In-Reply-To: <80435@nixpkgs.nixlore.dev>
References: <80435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80435#issuecomment-587576321
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wait a second, this is targeting staging. 

Also, the builds are passing on 20.03
```
Finished executing setuptoolsCheckPhase
/nix/store/4d2bxibs9bl4609a298mvbp376hhs6dc-python2.7-decorator-4.4.1
[09:22:09] jon@jon-desktop /home/jon/projects/nixpkgs (release-20.03)
$ nix-build -A python3Packages.decorator
/nix/store/nbsca0r5y0qnpjhh74hfl96mp8a6mbvz-python3.7-decorator-4.4.1
[09:22:19] jon@jon-desktop /home/jon/projects/nixpkgs (release-20.03)
$ nix-build -A python38Packages.decorator
/nix/store/9bw8xf24v0625ppjxcx1fpfq0ly7lax9-python3.8-decorator-4.4.1
[09:22:23] jon@jon-desktop /home/jon/projects/nixpkgs (release-20.03)
```
