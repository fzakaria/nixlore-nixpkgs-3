From: "char16t" <char16t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 1.9.5 -> 1.9.7
Date: Sun, 16 Jul 2017 21:22:49 +0000
Message-ID: <27293.c315638283@nixpkgs.nixlore.dev>
In-Reply-To: <27293@nixpkgs.nixlore.dev>
References: <27293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27293#issuecomment-315638283
X-GitHub-Login: char16t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I tested `vagrant up`, `vagrant ssh`, `vagrant halt`. Works well as I seen

Now I have no these messages:
```
Ignoring ffi-1.9.18 because its extensions are not built. Try: gem pristine ffi --version 1.9.18 
Ignoring unf_ext-0.0.7.4 because its extensions are not built. Try: gem pristine unf_ext --version 0.0.7.
Ignoring wdm-0.1.1 because its extensions are not built. Try: gem pristine wdm --version 0.1.1 
```
