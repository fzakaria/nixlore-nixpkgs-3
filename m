From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/php: init new php module for command line usage
Date: Sun, 17 Feb 2019 17:36:02 +0000
Message-ID: <55460.c464485494@nixpkgs.nixlore.dev>
In-Reply-To: <55460@nixpkgs.nixlore.dev>
References: <55460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55460#issuecomment-464485494
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't number 2 cause a rebuild of PHP each time since the inputs are changed?

Not necessarily. If such an option is set, the expression can return a `symlinkJoin`ed environment rather than the PHP derivation itself.
