From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A per-user configuration.nix
Date: Sat, 06 Sep 2014 20:57:46 +0000
Message-ID: <3990.c54728085@nixpkgs.nixlore.dev>
In-Reply-To: <3990@nixpkgs.nixlore.dev>
References: <3990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3990#issuecomment-54728085
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main problem is about privacy. /nix/store is world readable. We as a
whole community should think about this problem more, because it's becoming
a bottleneck in the nix expressiveness.

On Sat, Sep 6, 2014 at 10:50 PM, eduarrrd notifications@github.com wrote:

> Having a per-user configuration.nix would also allow to define services on
> a per user basis (through your systemd user instance).
> 
> Also: fonts and env variables.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/3990#issuecomment-54727900.

## 

www.debian.org - The Universal Operating System
