From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.47.1 -> 7.50.0
Date: Sun, 31 Jul 2016 14:42:02 +0000
Message-ID: <17152.c236433669@nixpkgs.nixlore.dev>
In-Reply-To: <17152@nixpkgs.nixlore.dev>
References: <17152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17152#issuecomment-236433669
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm confident curl doesn't cause a mass rebuild.

Now I see it does cause a nontrivial rebuild due to systemd indirectly depending on it. It wasn't the case about a year ago...
