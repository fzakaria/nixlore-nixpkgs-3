From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Mon, 09 Mar 2015 19:38:47 +0000
Message-ID: <2281.c77926183@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-77926183
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the thread on this issue shows that there are still issues with
getting deterministic builds.  The newer versions of nix makes it possible
to rebuild a single derivation, so it shouldn't be too hard to check for
determinism.  I don' t have the command handy.

On Mon, Mar 9, 2015 at 8:23 PM, Jaka Hudoklin notifications@github.com
wrote:

> I tried building system_tarball_pc with this branch and didn't get
> deterministic results of tarball, any idea how to reproduce this. Do you
> have some script that checks which store paths are non deterministic for
> closure?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-77923558.
