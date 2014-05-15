From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to configure multiple instances of mysql?
Date: Thu, 15 May 2014 15:53:43 +0000
Message-ID: <2660.c43227966@nixpkgs.nixlore.dev>
In-Reply-To: <2660@nixpkgs.nixlore.dev>
References: <2660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2660#issuecomment-43227966
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 15/05/2014 15:40, linquize wrote:

> What should I do to run multiple instances of mysql?
> 
> —
> Reply to this email directly or view it on GitHub 
> https://github.com/NixOS/nixpkgs/issues/2660.
> 
> Currently, nixos modules do not support running multiple instances of 
> the same service. However, you could copy the mysql nixos service .nix 
> and modify it in order to run another instance.
> I also hope in the future nixos modules will allow running multiple 
> instances of certain services by default.
