From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: include man pages in the output of vim_customizable.customize, add option to include gvim wrapper
Date: Sun, 20 Mar 2022 17:12:29 +0000
Message-ID: <26111.c1073294016@nixpkgs.nixlore.dev>
In-Reply-To: <26111@nixpkgs.nixlore.dev>
References: <26111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26111#issuecomment-1073294016
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if we also want to wrap vimtutor and other `${vim}/bin` outputs? Does anyone have a proposition for a more general solution? Then we could address the configurability issue for gvim's name in the same stroke.

Proposed solution to this in https://github.com/NixOS/nixpkgs/pull/164994
