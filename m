From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.11] dokieli, filesender, rosenpass-tools and 2 more: enable strictDeps and structuredAttrs
Date: Tue, 15 Dec 2026 08:54:40 +0000
Message-ID: <601174.c7729211530@nixpkgs.nixlore.dev>
In-Reply-To: <601174@nixpkgs.nixlore.dev>
References: <601174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601174#issuecomment-7729211530
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215085440.mesbjK4wSmXguA-x5EmXi00PivYZTuiydq8onkCMJcA@z>

> But I don't think changes like this need to be backported.

If they aren't backported now they need to be done when there's any merge conflicts later when we backport version bumps. So to avoid that step in the future I think it's best to do it now. 

This is not a big issue you're not a user of @NixOS/nixpkgs-merge-bot
