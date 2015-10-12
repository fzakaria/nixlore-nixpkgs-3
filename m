From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim: usable defaults
Date: Mon, 12 Oct 2015 15:06:56 +0000
Message-ID: <10233.c147426966@nixpkgs.nixlore.dev>
In-Reply-To: <10233@nixpkgs.nixlore.dev>
References: <10233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10233#issuecomment-147426966
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @matthiasbeyer. We must not provide any defaults except the ones that program do provide. Vim do not provide `default.vimrc`, it has an example. So users have to look at example and create their own (or copy the example).
If you need to manage your vim configuration we have https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/vim-plugins/vim-utils.nix#L281. Check this for example https://github.com/jagajaga/my_configs/blob/master/.nixpkgs/common.nix#L28
