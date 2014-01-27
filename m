From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: Append extraConfig to the generated config
Date: Mon, 27 Jan 2014 09:43:53 +0000
Message-ID: <1610.c33353092@nixpkgs.nixlore.dev>
In-Reply-To: <1610@nixpkgs.nixlore.dev>
References: <1610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1610#issuecomment-33353092
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But this change makes it impossible to override the default configuration (using mkOverride). It would be better to revive mkOrder to specify that the config is sshd.nix should come before user modules.
