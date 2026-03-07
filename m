From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override package used by module?
Date: Sat, 07 Mar 2026 23:39:01 +0000
Message-ID: <55366.c4017665809@nixpkgs.nixlore.dev>
In-Reply-To: <55366@nixpkgs.nixlore.dev>
References: <55366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55366#issuecomment-4017665809
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm inclined to close this issue at this point since my belief is that at some point an effort was made to try to add package options to relevant modules, which makes this a lot simpler as `nixpkgs.config.packageOverrides` or overlays is no longer necessary.
