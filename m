From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: 2.11.0 -> 2.11.2
Date: Wed, 07 Dec 2016 11:33:01 +0000
Message-ID: <20026.c265424807@nixpkgs.nixlore.dev>
In-Reply-To: <20026@nixpkgs.nixlore.dev>
References: <20026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20026#issuecomment-265424807
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lcisn You make a good point. Most people familiar with LaTeX should know that latex itself is missing. However I honestly have no idea how to make this work. The docs are pretty short: https://nixos.org/nixpkgs/manual/#sec-language-texlive
Can I make this work using a shell a la:
`nix-shell -p texstudio $OTHER_STUFF`? 
Would `OTHER_STUFF=texlive.comined.scheme-full` suffice?
