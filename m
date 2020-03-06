From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.09] brave: 1.3.118 -> 1.4.95
Date: Fri, 06 Mar 2020 08:17:11 +0000
Message-ID: <81078.c595654617@nixpkgs.nixlore.dev>
In-Reply-To: <81078@nixpkgs.nixlore.dev>
References: <81078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81078#issuecomment-595654617
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the following cherry-picks use commit starting with `1.4.95`, it should be conflict-less.  In any case, these bumps seem to need no other changes, so conflict resolution is trivial.

Stable branches do "fall behind" intentionally.  Only qualifying changes get _cherry-picked_ manually.
