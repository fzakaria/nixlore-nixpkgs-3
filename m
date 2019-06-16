From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: CVE-2019-5435
Date: Sun, 16 Jun 2019 12:22:20 +0000
Message-ID: <63203.c502447395@nixpkgs.nixlore.dev>
In-Reply-To: <63203@nixpkgs.nixlore.dev>
References: <63203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63203#issuecomment-502447395
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. That might just be because something int he dependency chain of `fetchpatch` requires something that isn't handled in that override. `fetchurl` should be fine for the patch, no?
