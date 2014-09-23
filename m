From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild / install-grub.pl broken in current master (may break upgrading between major NixOS releases)
Date: Tue, 23 Sep 2014 18:06:03 +0000
Message-ID: <4236.c56563354@nixpkgs.nixlore.dev>
In-Reply-To: <4236@nixpkgs.nixlore.dev>
References: <4236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4236#issuecomment-56563354
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to make everything a bit more confusing. I haven't been able to do a switch since at least Sep 11. I think I get the same error:

```
Use of uninitialized value $_[0] in substitution (s///) at /nix/store/bkz3imw9if5l7g17pyn4qdk7qn0v8j5d-perl-5.16.3/lib/perl5/5.16.3/File/Basename.pm line 341.
fileparse(): need a valid pathname at /nix/store/pmashz5671fadjfyxaxf6r0bcz5839m4-install-grub.pl line 361.
warning: error(s) occured while switching to the new configuration
```

I have been using rebuild test instead. NixOps deploy using the same nixpkgs checkout onto another machine has been fine though..

Last successful grub entry, for me, is from d43f1c86
