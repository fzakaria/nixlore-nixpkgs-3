From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Print old + new UID/GID when "warning: not applying GID change of group xyz"
Date: Tue, 18 Aug 2015 08:10:42 +0000
Message-ID: <9217.c132114990@nixpkgs.nixlore.dev>
In-Reply-To: <9217@nixpkgs.nixlore.dev>
References: <9217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9217#issuecomment-132114990
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's nothing to fix. If you want to get rid of the warning maybe you can
override the uid of the nixos module.

On Tuesday, August 18, 2015, Profpatsch notifications@github.com wrote:

> How do I even fix this, do I have to manually change all files and then
> the UID/GID?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9217#issuecomment-132105053.

## 

NixOS Linux http://nixos.org
