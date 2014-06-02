From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: add config option to generate global vimrc
Date: Mon, 02 Jun 2014 17:05:06 +0000
Message-ID: <959.c44863762@nixpkgs.nixlore.dev>
In-Reply-To: <959@nixpkgs.nixlore.dev>
References: <959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/959#issuecomment-44863762
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There can be a few reasons to configure vim globally... for example, if you are the only person using some machine, but you have configured multiple users; or for example, if you want to apply some configuration defaults for your deployment which are different from the stock vim configuration.

The latter is what Ubuntu does: by default, Ubuntu installs a global vimrc which enables some vim features by default, such as colored syntax (which almost everybody finds useful), among other features.

It's useful to set global defaults when you're deploying software, even if some users want to further personalize the configuration.
