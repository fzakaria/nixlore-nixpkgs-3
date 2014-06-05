From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add system.unsafeOverrides to quick replace system dependencies
Date: Thu, 05 Jun 2014 19:08:42 +0000
Message-ID: <2837.c45261136@nixpkgs.nixlore.dev>
In-Reply-To: <2837@nixpkgs.nixlore.dev>
References: <2837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2837#issuecomment-45261136
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very happy with the description and maybe with the name (should it
more general than securityUpdates?). Also I'm going to see if it's possible
to restrict the type to be a list of { old, new } (is the naming of the
attributes ok?).

On Thu, Jun 5, 2014 at 7:48 PM, Eelco Dolstra notifications@github.com
wrote:

> You're right, the interface shouldn't change. So +1 on merging if it works.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/2837#issuecomment-45251592.

## 

www.debian.org - The Universal Operating System
