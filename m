From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 apps have no widget themes
Date: Tue, 02 Dec 2014 19:44:22 +0000
Message-ID: <5053.c65291537@nixpkgs.nixlore.dev>
In-Reply-To: <5053@nixpkgs.nixlore.dev>
References: <5053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5053#issuecomment-65291537
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If GTK_PREFIX_DATA accepts only a single path there must be a reason. I
don't want to patch gtk that way. I think it should be enough to do a
buildEnv of themes in configuration.nix and the user can choose it from the
gui. For custom user themes, the user can simply point GTK_DATA_PREFIX to
its own theme. Or something like that, have to investigate more.

On Tue, Dec 2, 2014 at 8:24 PM, Thomas Tuegel notifications@github.com
wrote:

> Right now, I'm setting the gtk3 theme system-wide and pointing
> GTK_DATA_PREFIX at the store path for that theme. I don't know what's
> different about gtk2--I have never had theme problems there.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5053#issuecomment-65288322.

## 

NixOS Linux http://nixos.org
