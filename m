From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: include man pages in the output of vim_customizable.customize, add option to include gvim wrapper
Date: Sun, 11 Jun 2017 04:12:47 +0000
Message-ID: <26111.c307605186@nixpkgs.nixlore.dev>
In-Reply-To: <26111@nixpkgs.nixlore.dev>
References: <26111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26111#issuecomment-307605186
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we also want to wrap vimtutor and other `${vim}/bin` outputs? Does anyone have a proposition for a more general solution? Then we could address the configurability issue for gvim's name in the same stroke.
