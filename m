From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add normal theme support for slim and slimlock
Date: Sun, 09 Mar 2014 10:35:18 +0000
Message-ID: <1682.c37123885@nixpkgs.nixlore.dev>
In-Reply-To: <1682@nixpkgs.nixlore.dev>
References: <1682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1682#issuecomment-37123885
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric I think I've solved it. No duplicate code and there is no need to set additional parameters in configuration.nix
So now the users won't make any changes in their configurations but everything (I mean slimlock theme) will work.
