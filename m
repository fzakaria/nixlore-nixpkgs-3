From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils.vimrcFile: fixes packpath order
Date: Thu, 20 Feb 2020 11:23:16 +0000
Message-ID: <78385.c588972095@nixpkgs.nixlore.dev>
In-Reply-To: <78385@nixpkgs.nixlore.dev>
References: <78385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78385#issuecomment-588972095
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`coc-nvim` put in `configure.packages.plugins.start` fails to load for me with this change applied, whereas it works fine with `configure.plug.plugins`.
