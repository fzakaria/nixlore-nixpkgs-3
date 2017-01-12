From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbot: init at 9d686ee70c6b2073da626fa08e38a8e988b5c5b4
Date: Thu, 12 Jan 2017 12:34:26 +0000
Message-ID: <21809.c272152357@nixpkgs.nixlore.dev>
In-Reply-To: <21809@nixpkgs.nixlore.dev>
References: <21809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21809#issuecomment-272152357
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc fixed what you mentioned, it still does not build though, and I do not know how to resolve this error:

```
error: anonymous function at /home/m/archive/development/contrib/nixpkgs/pkgs/development/node-packages/default-v6.nix:1:1 called with unexpected argument ‘generated’, at /home/m/archive/development/contrib/nixpkgs/lib/customisation.nix:56:12
```
