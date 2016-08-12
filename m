From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: 0.7.0 -> 0.8.0
Date: Fri, 12 Aug 2016 14:08:04 +0000
Message-ID: <17693.c239455795@nixpkgs.nixlore.dev>
In-Reply-To: <17693@nixpkgs.nixlore.dev>
References: <17693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17693#issuecomment-239455795
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Won't there be a problem with `pkgs.nerdfonts.override { withFont = "Inconsolata Nerd Font"; };` given that there are spaces in the font name that aren't escaped?
