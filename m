From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we make "mtr" use a setuid wrapper?
Date: Wed, 28 Jan 2015 21:35:41 +0000
Message-ID: <6034.c71921147@nixpkgs.nixlore.dev>
In-Reply-To: <6034@nixpkgs.nixlore.dev>
References: <6034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6034#issuecomment-71921147
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I am aware setuid is only something that can be done in NixOS by
creating wrappers in /var/setuid-wrappers using the setting you were
talking about in your previous message.
On Jan 28, 2015 1:21 PM, "Christian Theune" notifications@github.com
wrote:

> Your answer tells me there's an option for me to make it setuid that I'm
> not aware of a way to customize this per installation.
> 
> I'm currently using nix / nixpkgs on OS X. I saw the helper code but I'm
> not good enough yet to infer how to apply this for an installation I did
> via 'nix-env -i mtr'. Mind pointing me in the right direction for
> individually enabling setuid?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6034#issuecomment-71918637.
