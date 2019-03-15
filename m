From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsd: init at 0.13.0
Date: Fri, 15 Mar 2019 14:54:29 +0000
Message-ID: <57116.c473317407@nixpkgs.nixlore.dev>
In-Reply-To: <57116@nixpkgs.nixlore.dev>
References: <57116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57116#issuecomment-473317407
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is odd, I'm building it on darwin 10.12 without any issue. 
```
$ nix-build -A lsd
/nix/store/hdmzw3rh86vdsldz44k0k8c5x3vdljbv-lsd-0.13.0
```
maybe nix-daemon is running with sandbox=true, can you try restarting nix-daemon?
