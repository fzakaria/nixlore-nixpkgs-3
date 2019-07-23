From: "garrett-hopper" <garrett-hopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nzbget: Fix script for copying default config file template
Date: Tue, 23 Jul 2019 22:57:21 +0000
Message-ID: <51235.c514413602@nixpkgs.nixlore.dev>
In-Reply-To: <51235@nixpkgs.nixlore.dev>
References: <51235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51235#issuecomment-514413602
X-GitHub-Login: garrett-hopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having an issue with the NzbGet service not creating the parent directory before trying to copy the default config.
https://github.com/NixOS/nixpkgs/commit/58d69519718d71f5794c87404bac4ee44b16a5cd#r34419534
