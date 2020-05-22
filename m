From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add Emacs packages: apheleia, isearch-prop, isearch-plus
Date: Fri, 22 May 2020 22:30:50 +0000
Message-ID: <81061.c632932883@nixpkgs.nixlore.dev>
In-Reply-To: <81061@nixpkgs.nixlore.dev>
References: <81061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81061#issuecomment-632932883
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a general rule I'm reluctant to add manually package emacs packages, they tend to not get updated for many, many years and get broken over time.
> 
> I'd much rather pester the respective upstreams for a Melpa push if possible.

I've asked for Melpa recipes from the package managers of: apheleia, evil-markdown, helm-linux-disks, helm-wikipedia, helm-taskrunner, mu4e-patch, and org-auto-expand. 

The maintainer of git-undo has expressed interest in merging it into core Emacs. The maintainer of this fork of evil-numbers has gotten in contact in the past with the inactive maintainer of the upstream evil-numbers, but they seem to have broken off contact.

The maintainers of youtube-dl, isearch-plus, and isearch-prop don't want to publish to Melpa.
