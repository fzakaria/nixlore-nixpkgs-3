From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] start dhcpcd after network-interfaces
Date: Sun, 31 Aug 2014 16:42:50 +0000
Message-ID: <3899.c53993548@nixpkgs.nixlore.dev>
In-Reply-To: <3899@nixpkgs.nixlore.dev>
References: <3899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3899#issuecomment-53993548
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes let me grab it.
Am 31.08.2014 18:36 schrieb "Eelco Dolstra" notifications@github.com:

> Hm, we can do this as a workaround, but then there should be a comment in
> the source indicating that it _is_ a workaround. Adding random delays to
> the boot is not a real fix...
> 
> Do you have journal log output from a boot where dhcpcd failed?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/3899#issuecomment-53993392.
