From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed: Add fedoraproject mirror.
Date: Sun, 08 Jan 2017 21:19:23 +0000
Message-ID: <21752.c271180287@nixpkgs.nixlore.dev>
In-Reply-To: <21752@nixpkgs.nixlore.dev>
References: <21752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21752#issuecomment-271180287
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This caused a mass rebuild directly on master.  I amended the expression so that there's no new attribute exposed to the builder and thus rebuild isn't caused (and cancelled ~32k Hydra jobs).
