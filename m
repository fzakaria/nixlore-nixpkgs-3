From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage1: add copytoram support
Date: Sun, 30 Apr 2017 09:22:48 +0000
Message-ID: <25005.c298221385@nixpkgs.nixlore.dev>
In-Reply-To: <25005@nixpkgs.nixlore.dev>
References: <25005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25005#issuecomment-298221385
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works snappy with the following boot option:

```nix
{
 boot.kernelParams = [ "copytoram=1" ]; 
}
```
