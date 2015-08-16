From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd service sometimes fail immediately after system update
Date: Sun, 16 Aug 2015 08:44:43 +0000
Message-ID: <9266.c131504282@nixpkgs.nixlore.dev>
In-Reply-To: <9266@nixpkgs.nixlore.dev>
References: <9266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9266#issuecomment-131504282
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sunday, August 16, 2015, Bjørn Forsman notifications@github.com wrote:

> It might be. But normal service restarts are generally quick (I can do sudo
> systemctl restart libvirtd in <1 second).
>
> Systemd is quite async. Doing systemcltl start may return immediately but
> still do something in the background for several seconds.

##

NixOS Linux http://nixos.org
