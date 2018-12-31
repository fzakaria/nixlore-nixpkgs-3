From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable doesn't have ``view``
Date: Mon, 31 Dec 2018 12:08:03 +0000
Message-ID: <11442.c450638722@nixpkgs.nixlore.dev>
In-Reply-To: <11442@nixpkgs.nixlore.dev>
References: <11442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11442#issuecomment-450638722
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we would just make the vim interface identical to the neovim interace (so `vim.override{}` instead of `vim_configurable.customize` and remove the `name` thing altogether. The old interface can then be left as-is for backwards compatibility.
