From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: fix completions patch
Date: Thu, 20 Feb 2020 16:09:53 +0000
Message-ID: <80456.c589158568@nixpkgs.nixlore.dev>
In-Reply-To: <80456@nixpkgs.nixlore.dev>
References: <80456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80456#issuecomment-589158568
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll have to update your nixpkgs channel in order to get the fix. It was just merged yesterday, so you're probably still on an older revision. The most telltale sign of that is the patch fails at line 776 -- the updated patch is starts much later, at line 844.
