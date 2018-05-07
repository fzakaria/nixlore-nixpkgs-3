From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 0.590 -> 0.600
Date: Mon, 07 May 2018 13:04:37 +0000
Message-ID: <40077.c387057810@nixpkgs.nixlore.dev>
In-Reply-To: <40077@nixpkgs.nixlore.dev>
References: <40077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40077#issuecomment-387057810
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timbertson unrelated to this pull request I get the following error when building nix-pin:

```
building '/nix/store/brzrcsarx00r4iy9aagds7dd5vbbsjq4-nix-pin-0.3.0.drv'...
unpacking sources
unpacking source archive /nix/store/lfhbznjwq9jd0wwwgk8pja7w0isjnwdf-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
bin/nix-pin:252: error: Incompatible return value type (got "None", expected "Pin")
builder for '/nix/store/brzrcsarx00r4iy9aagds7dd5vbbsjq4-nix-pin-0.3.0.drv' failed with exit code 1
error: build of '/nix/store/brzrcsarx00r4iy9aagds7dd5vbbsjq4-nix-pin-0.3.0.drv' failed
```
