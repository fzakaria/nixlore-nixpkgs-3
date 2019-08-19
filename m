From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.10.0 -> 3.11.0
Date: Mon, 19 Aug 2019 18:58:30 +0000
Message-ID: <66951.c522710180@nixpkgs.nixlore.dev>
In-Reply-To: <66951@nixpkgs.nixlore.dev>
References: <66951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66951#issuecomment-522710180
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

top-level/aliases.nix
```
  piwik = matomo; # added 2018-01-16
```
looks like my review just picked that up first when doing the derivation output diff
