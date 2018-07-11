From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: MACs or Ciphers can't get overwritten (on 18.03)
Date: Wed, 11 Jul 2018 22:20:54 +0000
Message-ID: <43294.c404328928@nixpkgs.nixlore.dev>
In-Reply-To: <43294@nixpkgs.nixlore.dev>
References: <43294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43294#issuecomment-404328928
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can relatively easily use a module from unstable: https://nixos.org/nixos/manual/index.html#sec-replace-modules

I'm not quite sure what changes warrant a backport, it's usually just security and bug fixes. This change might be a candidate for too though.
