From: "kendricktan" <kendricktan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to Install PyTorch CUDA on non NixOS Machines
Date: Tue, 28 Aug 2018 13:00:26 +0000
Message-ID: <45692.c416575026@nixpkgs.nixlore.dev>
In-Reply-To: <45692@nixpkgs.nixlore.dev>
References: <45692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45692#issuecomment-416575026
X-GitHub-Login: kendricktan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, the error I get is: (Its on the original post)
```
impure path /usr/local/cuda/lib64/libcudart.so' used in link
```

I've tried to add 
```nix
{ sandbox = true; }
```
 it as per the suggestions from the IRC to `config.nix` but the same error still surfaces.
