From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make nix-modules available when defining user environments.
Date: Sun, 12 Oct 2014 14:57:23 +0000
Message-ID: <4493.c58803208@nixpkgs.nixlore.dev>
In-Reply-To: <4493@nixpkgs.nixlore.dev>
References: <4493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4493#issuecomment-58803208
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ts468 I don't get the usefulness of this PR, can you explain? If you want
to load a list of modules which is not in nixpkgs, you can use `imports = [
... ];`, instead of introducing another way to import nix expressions.

On Sun, Oct 12, 2014 at 4:06 PM, ts468 notifications@github.com wrote:

> @aristidb https://github.com/aristidb , I don't quite understand what
> you want to make a function. Do you mean it should be possible to pass in a
> configuration through a function argument like for "nixpkgs/config.nix"?
> 
> @lethalman https://github.com/lethalman, sorry, I'm lost. Where would
> you suggest to import what?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4493#issuecomment-58800411.

## 

www.debian.org - The Universal Operating System
