From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift doesn't work with geoclue location provider
Date: Tue, 01 Jan 2019 16:26:54 +0000
Message-ID: <45994.c450741299@nixpkgs.nixlore.dev>
In-Reply-To: <45994@nixpkgs.nixlore.dev>
References: <45994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45994#issuecomment-450741299
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's complicated. As of the new version we can *probably* now just edit the config file (hard to tell, they've been changing things and there is no documentation). The best way to do that is a nixos module, i.e. https://github.com/NixOS/nixpkgs/pull/45306
