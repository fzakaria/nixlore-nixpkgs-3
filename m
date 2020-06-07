From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password: 0.10.0 -> 1.0.0
Date: Sun, 07 Jun 2020 18:09:18 +0000
Message-ID: <88933.c640257359@nixpkgs.nixlore.dev>
In-Reply-To: <88933@nixpkgs.nixlore.dev>
References: <88933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88933#issuecomment-640257359
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus I downloaded the linux file from their website, and this is the hash I'm getting:

```
$ nix-hash --type sha256 --flat --base32 ~/Downloads/op_linux_amd64_v1.0.0.zip
00w1ywjg4bmh2dw3099fwswjr29zwfx2sjgqa8djfiaji49gwxcf
```

I tried downloading the file again, the hash remains the same. 

When I try to build the package on Linux, I'm getting the very same error.
