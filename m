From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icr: 0.5.0 -> 0.6.0
Date: Wed, 08 May 2019 21:29:55 +0000
Message-ID: <61156.c490657946@nixpkgs.nixlore.dev>
In-Reply-To: <61156@nixpkgs.nixlore.dev>
References: <61156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61156#issuecomment-490657946
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nox-review` builds for me, non-nixos linux x86_64, but executing `icr` complains:

```
Can not find `crystal` command. Make sure you have crystal installed.
```

Surely this should be `makeWrapper`ed into the `PATH` rather than relying on the execution environment's `crystal`?
