From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have git ask password in the terminal as the default option.
Date: Wed, 10 Feb 2021 11:55:31 +0000
Message-ID: <24311.c776656977@nixpkgs.nixlore.dev>
In-Reply-To: <24311@nixpkgs.nixlore.dev>
References: <24311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24311#issuecomment-776656977
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `SSH_ASKPASS` is set by `programs.ssh`: [nixos/modules/programs/ssh.nix#L264](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/ssh.nix#L264)
> 
> Setting `programs.ssh.askPassword = "";` disables this and reverts git to use the terminal to ask for the password.

Seems this works for me - @solna86 can you confirm?
