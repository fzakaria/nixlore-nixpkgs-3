From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable doesn't have ``view``
Date: Fri, 04 Dec 2015 12:41:58 +0000
Message-ID: <11442.c161957930@nixpkgs.nixlore.dev>
In-Reply-To: <11442@nixpkgs.nixlore.dev>
References: <11442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11442#issuecomment-161957930
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because there is only one name to call your configurable vim. And it's defined by https://github.com/magnetophon/nixosConfig/blob/master/vim.nix#L7. So there is also no `gvim`, but there is `<your name of custom vim> -g`.
