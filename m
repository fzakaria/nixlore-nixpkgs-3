From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandb: fix apropos
Date: Mon, 12 Sep 2016 08:03:57 +0000
Message-ID: <18521.c246276065@nixpkgs.nixlore.dev>
In-Reply-To: <18521@nixpkgs.nixlore.dev>
References: <18521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18521#issuecomment-246276065
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be better if the manual database generation step could be avoided. It could be probably done here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/system-path.nix#L148
