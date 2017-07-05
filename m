From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic init at 1.6.1
Date: Wed, 05 Jul 2017 15:47:49 +0000
Message-ID: <26584.c313143859@nixpkgs.nixlore.dev>
In-Reply-To: <26584@nixpkgs.nixlore.dev>
References: <26584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26584#issuecomment-313143859
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I was able to reproduce your build error after setting `nix.useSandbox = true;` in my `configuration.nix`!  I'm patching the script interpreters now and everything works.
