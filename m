From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix ZFS root mount
Date: Sun, 20 Sep 2015 02:51:01 +0000
Message-ID: <9905.c141732051@nixpkgs.nixlore.dev>
In-Reply-To: <9905@nixpkgs.nixlore.dev>
References: <9905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9905#issuecomment-141732051
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try 0.6.5.1 and let me know if the problem persists.

On Sat, Sep 19, 2015, 18:36 Carter Charbonneau notifications@github.com
wrote:

> I need to use -o zfsutil on my system with mountpoint=legacy, which
> should be noted was not required before.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9905#issuecomment-141724397.
