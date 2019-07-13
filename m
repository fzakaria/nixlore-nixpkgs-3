From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2018.10.3 -> 2019.7.0
Date: Sat, 13 Jul 2019 17:19:52 +0000
Message-ID: <64349.c511139264@nixpkgs.nixlore.dev>
In-Reply-To: <64349@nixpkgs.nixlore.dev>
References: <64349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64349#issuecomment-511139264
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericnorris How did you generate the `deps.nix` file? I've tried doing this with `dep2nix` with a git checkout but it always fails with

```
error checking out branch: Unexpected error while defensively cleaning up after possible derelict nested submodule directories
```
