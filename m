From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: decorator: fix Python 2 build
Date: Tue, 18 Feb 2020 17:20:31 +0000
Message-ID: <80435.r360526249@nixpkgs.nixlore.dev>
In-Reply-To: <80435@nixpkgs.nixlore.dev>
References: <80435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80435#pullrequestreview-360526249
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff LGTM

```
[09:18:56] jon@jon-desktop /home/jon/projects/nixpkgs ((52fa957f827...))
$ nix build -f . pythonPackages.decorator python3Packages.decorator python38Packages.decorator
[2 built, 20 copied (138.5 MiB), 24.4 MiB DL]
```
