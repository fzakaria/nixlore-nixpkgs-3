From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtags: 2.8-p1 -> 2.10
Date: Thu, 01 Jun 2017 22:17:47 +0000
Message-ID: <26280.c305636266@nixpkgs.nixlore.dev>
In-Reply-To: <26280@nixpkgs.nixlore.dev>
References: <26280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26280#issuecomment-305636266
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-prefetch-git is also consistent on my system:

```bash
nix-prefetch-git --fetch-submodules https://github.com/andersbakken/rtags.git refs/tags/v2.10
{                                 
  "url": "https://github.com/andersbakken/rtags.git",               
  "rev": "3b3ace901f53827daef81d4c13658ec4feb318b4",                
  "date": "2017-05-26T14:04:03-07:00",                              
  "sha256": "1swcz4p5v6zqzqrxdbxbcvy009k509s4ni8qqg1wyp537qcibwdb", 
  "fetchSubmodules": true         
}
```
