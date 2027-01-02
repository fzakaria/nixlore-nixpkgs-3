From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/team-list.nix: Add a team for Asahi
Date: Sat, 02 Jan 2027 09:28:46 +0000
Message-ID: <610400.c8303738627@nixpkgs.nixlore.dev>
In-Reply-To: <610400@nixpkgs.nixlore.dev>
References: <610400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610400#issuecomment-8303738627
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to be added, yes ❤️
> 
> One possible concern is whether we should use the "asahi" name, which may give the false impression of official support in Nixpkgs. I had the idea to call this `aslx`, and link to the AsahiLinux github org in `scope`. Maybe you have better ideas?

Added!

For your second point, I see what you mean. I originally was cautious, and tried to word the scope to make it clear that it wasn't just the asahi upstream contributors making a corresponding team downstream, or that it was any way officially endorsed by the AsahiLinux project, which it is very much not right now. However, you do make a good point that it could indicate that we support NixOS on apple silicon out of the box...

I was going to point out that there are teams called `gitlab` and `jetbrains`, but none of them are really a hardware support team. Honestly, I think it will be fine, mainly because teams aren't really a public part of the system, and there's no actual documentation anywhere indicating that people can install NixOS on apple silicon. There is the `darwin` team, which supports building packages for darwin/macOS, but doesn't actually interface with the system at all, that's all for the nix-darwin project outside of nixpkgs.

TLDR: I think it's fine? We're not changing any documentation to show that installation on apple silicon is possible, and team names don't really indicate any semblance of upstream support/endorsement.
