From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bash: Improve Emacs detection for PS1
Date: Thu, 29 Aug 2019 21:57:21 +0000
Message-ID: <67728.c526377903@nixpkgs.nixlore.dev>
In-Reply-To: <67728@nixpkgs.nixlore.dev>
References: <67728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67728#issuecomment-526377903
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably safe, but I'm a little bit surprised it is necessary. I thought INSIDE_EMACS would always be set in these cases?
