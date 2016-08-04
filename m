From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: fix #16641 again, undoing part of 07fc652
Date: Thu, 04 Aug 2016 21:24:06 +0000
Message-ID: <17487.c237687994@nixpkgs.nixlore.dev>
In-Reply-To: <17487@nixpkgs.nixlore.dev>
References: <17487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17487#issuecomment-237687994
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But the drivers option only contains drivers that are mentioned explicitly in knownVideoDrivers, see here:

I disagree (or misunderstand your meaning. There's that `xf86video${name}` auto-choice to generate `driver` if missing in the explicit list, in the very lines you reference.
