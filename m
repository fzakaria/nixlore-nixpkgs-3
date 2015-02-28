From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing meld and leafpad results in conflicts
Date: Sat, 28 Feb 2015 00:00:29 +0000
Message-ID: <6595.c76495582@nixpkgs.nixlore.dev>
In-Reply-To: <6595@nixpkgs.nixlore.dev>
References: <6595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6595#issuecomment-76495582
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That gschemas.compiled shouldn't be there.

On Sat, Feb 28, 2015 at 12:57 AM, bobvanderlinden notifications@github.com
wrote:

> I try to install meld while leadpad is already installed:
> 
> nix-env -i meld
> 
> This resulted in a error suggesting me to set the priority of one leafpad
> or meld higher (similar to the message shown below). I set the priotity of
> leafpad to 2, but after rerunning the above command again, it resulted in
> the next set of packages I needed to prioritize. This is shown below:
> 
> installing ‘meld-3.12.3’
> building path(s) ‘/nix/store/rk88k0xibbac80h8rig7jr1b45zm8sz2-user-environment’
> Wide character in die at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
> collision between ‘/nix/store/sdzasfy532ani7jb4n55hgzw60hf5jgz-finalterm-git-5ccde4e8/share/glib-2.0/schemas/gschemas.compiled’ and ‘/nix/store/1l57xj9mi30a5dd9zbzdqsrqr3l7ckar-meld-3.12.3/share/glib-2.0/schemas/gschemas.compiled’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
> builder for ‘/nix/store/9wcx60dvv8y3kcqxmi7kkx92h98ny8wj-user-environment.drv’ failed with exit code 255
> error: build of ‘/nix/store/9wcx60dvv8y3kcqxmi7kkx92h98ny8wj-user-environment.drv’ failed
> 
> I was worried I was going down the rabbit hole, so I stopped here.
> 
> I'm on (as far as I know) an up-to-date stable channel on my profile and
> system. I'd think prioritization shouldn't be needed on stable, but I might
> be misunderstanding what is happening?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6595.

## 

NixOS Linux http://nixos.org
