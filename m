From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: linux file capabilities
Date: Thu, 12 Mar 2015 19:19:24 +0000
Message-ID: <6768.c78578269@nixpkgs.nixlore.dev>
In-Reply-To: <6768@nixpkgs.nixlore.dev>
References: <6768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-78578269
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes there are such programs. And yes it's certainly ugly, perhaps @edolstra
has a better solution.

On Thu, Mar 12, 2015 at 7:18 PM, Nikita Mikhailov notifications@github.com
wrote:

> @lethalman https://github.com/lethalman I wonder if there are such
> programs. Well ok, copying will work in some cases(I just tested with
> dumpcap, it works) but it looks even worse and hacky to me, because now we
> copy potentially large binaries out of nixstore where they belong and loose
> all nix features. And it doesn't work without nixos.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-78554089.

## 

NixOS Linux http://nixos.org
