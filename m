From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt59: darwin compatibility
Date: Mon, 13 Nov 2017 18:25:17 +0000
Message-ID: <31570.r76201099@nixpkgs.nixlore.dev>
In-Reply-To: <31570@nixpkgs.nixlore.dev>
References: <31570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31570#pullrequestreview-76201099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
these derivations will be built:
  /nix/store/lf4lzy6kby0ai7aybnck5gbpvw8n3vjr-qtbase-5.9.1.drv
error: a 'x86_64-darwin' is required to build '/nix/store/lf4lzy6kby0ai7aybnck5gbpvw8n3vjr-qtbase-5.9.1.drv', but I am a 'x86_64-linux'
```
