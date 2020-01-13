From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: python: refreshing virtualenv section for venv
Date: Mon, 13 Jan 2020 20:47:53 +0000
Message-ID: <77569.c573863040@nixpkgs.nixlore.dev>
In-Reply-To: <77569@nixpkgs.nixlore.dev>
References: <77569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77569#issuecomment-573863040
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what do you recommend this looking like?

```
  (python.pkgs.virtualenv.venvHook.withName "dev-venv")
  python.pkgs.virtualenv.venvHook # alias for .withName "venv"
```
