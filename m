From: "nelind3" <nelind3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Unified PAM settings for different display managers
Date: Sat, 30 May 2026 23:32:33 +0000
Message-ID: <17044.c4585151792@nixpkgs.nixlore.dev>
In-Reply-To: <17044@nixpkgs.nixlore.dev>
References: <17044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17044#issuecomment-4585151792
X-GitHub-Login: nelind3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could likely also avoid instances like #526154 where multiple display managers copy bad practice from each other. Though lemures also now highlights how we would still need to allow display managers to tweak the common default. We already have the default display manager module providing options that are relevant for all display managers. Seems sensible to have some default PAM stack in there too.
