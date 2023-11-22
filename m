From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Wed, 22 Nov 2023 11:21:47 +0000
Message-ID: <17162.c1822584164@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-1822584164
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I recently built the entire release packageset, and `http://cdn.unrealengine.com/` accounts for more than half of the failed jobs.

- https://github.com/NixOS/nixpkgs/pull/268097#issuecomment-1822000151

I don't know why `hydra.nixos.org` isn't failing these jobs too.  It must have a private cache for these FODOs that isn't exposed via `cache.nixos.org`.
