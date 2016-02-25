From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eclipse-plugins-cup: fix plugin file names
Date: Thu, 25 Feb 2016 23:55:41 +0000
Message-ID: <13164.c189040339@nixpkgs.nixlore.dev>
In-Reply-To: <13164@nixpkgs.nixlore.dev>
References: <13164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13164#issuecomment-189040339
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking pretty good overall, just need to fix the `bildInputs = [ zest ];` line and please also squash the `eclipse-plugins-cup: remove plugins.nix.orig that was wrongly added.` into the `eclipse-plugin-zest: init at 3.9.101` commit.
