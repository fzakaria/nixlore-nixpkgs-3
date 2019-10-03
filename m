From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxxabi: don't depend on libunwind
Date: Thu, 03 Oct 2019 23:35:42 +0000
Message-ID: <70321.c538168853@nixpkgs.nixlore.dev>
In-Reply-To: <70321@nixpkgs.nixlore.dev>
References: <70321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70321#issuecomment-538168853
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no change in closure size, so probably wasn't being used
```
[nix-shell:~/.cache/nix-review/pr-70321]$ nix path-info -Sh ./results/libcxxabi
/nix/store/8pyhq0s845k3bwhwk27n3r3qr4cphal1-libc++abi-7.1.0       27.6M
[16:34:53] jon@jon-workstation ~/projects/nixpkgs (master)
$ nix path-info -Sh ./result
/nix/store/83rjaci4x5g173d69q4h78qmvrv9lz15-libc++abi-7.1.0       27.6M
```
