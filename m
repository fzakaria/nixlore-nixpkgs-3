From: "mdekstrand" <mdekstrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: build info manual
Date: Sun, 28 Feb 2016 20:29:34 +0000
Message-ID: <13527.c189941765@nixpkgs.nixlore.dev>
In-Reply-To: <13527@nixpkgs.nixlore.dev>
References: <13527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13527#issuecomment-189941765
X-GitHub-Login: mdekstrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on preparing the patch. I have added `outputs = [ "out" "info" ];`, but the build worked before without that line; is it necessary? what does it do? Nano's install process seems to automatically install the info pages in wherever nix gets its package contents by default.
