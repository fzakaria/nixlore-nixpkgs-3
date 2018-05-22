From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: restore ability to override python for modules
Date: Tue, 22 May 2018 20:57:43 +0000
Message-ID: <40920.c391138263@nixpkgs.nixlore.dev>
In-Reply-To: <40920@nixpkgs.nixlore.dev>
References: <40920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40920#issuecomment-391138263
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I'm not sure if creating the wrapper unconditionally is a good idea. Creating a wrapper yourself is pretty straightforward, while disabling it would be pretty tricky.

I absolutely understand your point. The reason why I filed this patch was to retain the behavior with VIM 8.0 where the `python` argument from `vim_configurable.override` was used for VIM scripts.
Admittedly I'm not sure how to proceed here, so do you think it's easier/better to create the wrapper locally or should we somehow provide this functionality in `nixpkgs`? Unless I'd close this for now %)
