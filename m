From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gccemacs packaging
Date: Tue, 17 Nov 2020 03:40:58 +0000
Message-ID: <87400.c728666491@nixpkgs.nixlore.dev>
In-Reply-To: <87400@nixpkgs.nixlore.dev>
References: <87400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87400#issuecomment-728666491
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing Emacs package builder doesn't seem to work, as `comp-eln-load-path` isn't populated in the builder sandbox. Here's a PR toward making it work again: https://github.com/NixOS/nixpkgs/pull/104010
