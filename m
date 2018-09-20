From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide `hunspell` dictionary with `fr_FR.dict`
Date: Thu, 20 Sep 2018 18:37:09 +0000
Message-ID: <46940.c423288963@nixpkgs.nixlore.dev>
In-Reply-To: <46940@nixpkgs.nixlore.dev>
References: <46940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46940#issuecomment-423288963
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "any" dictionary is the union of all other dictionaries (which are more "opinionated"). For a spell checker I think it makes sense use the broadest dictionnary as the default, ie make fr_FR a symlink to fr-any.
