From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: include man pages in the output of vim_customizable.customize, add option to include gvim wrapper
Date: Fri, 26 May 2017 14:36:43 +0000
Message-ID: <26111.c304299720@nixpkgs.nixlore.dev>
In-Reply-To: <26111@nixpkgs.nixlore.dev>
References: <26111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26111#issuecomment-304299720
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks reasonable to me; my only question is whether there should be a separate flag for giving the gvim wrapper its own name (rather than `g${name}`).  But I can definitely understand wanting to leave that out for now, especially given that previously gvim was completely unavailable, and apparently there weren't any complaints about that...
