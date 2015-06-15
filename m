From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mariadb darwin
Date: Mon, 15 Jun 2015 17:37:08 +0000
Message-ID: <8347.c112149000@nixpkgs.nixlore.dev>
In-Reply-To: <8347@nixpkgs.nixlore.dev>
References: <8347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8347#issuecomment-112149000
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Staging is for changes which require a mass rebuild, so anything core like
ncurses need to go through there first so users of master don't have to
rebuild everrything.

On Mon, Jun 15, 2015, 09:53 pmahoney notifications@github.com wrote:

> Can you explain the distinction between master and staging? (Just
> ignorance on my part)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8347#issuecomment-112135125.
