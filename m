From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option broken on lastest ustable
Date: Thu, 18 Oct 2018 12:46:22 +0000
Message-ID: <48655.c430994707@nixpkgs.nixlore.dev>
In-Reply-To: <48655@nixpkgs.nixlore.dev>
References: <48655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48655#issuecomment-430994707
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output on my system (`18.09.git.c06f530 (Jellyfish)`):

```
nixos-option programs.ipfs
error: attribute 'ipfs' missing
This attribute set contains:
/run/current-system/sw/bin/nixos-option: eval: line 319: syntax error near unexpected token `newline'
```
