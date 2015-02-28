From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing meld and leafpad results in conflicts
Date: Sat, 28 Feb 2015 11:02:27 +0000
Message-ID: <6595.c76521520@nixpkgs.nixlore.dev>
In-Reply-To: <6595@nixpkgs.nixlore.dev>
References: <6595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6595#issuecomment-76521520
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gschemas.compiled is already solved by the glib setup hook, but maybe meld
uses a different way to install those gschemas.

On Sat, Feb 28, 2015 at 8:07 AM, Vladimír Čunát notifications@github.com
wrote:

> The icon-theme.cache files should be auto-deleted after bf521d7
> https://github.com/NixOS/nixpkgs/commit/bf521d7b55fb4913c895946f9d0af2e89fc36033.
> @lethalman https://github.com/lethalman, maybe solve gschemas.compiled
> in a similar way?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6595#issuecomment-76514754.

## 

NixOS Linux http://nixos.org
