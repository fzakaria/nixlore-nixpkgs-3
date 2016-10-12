From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetch*: print a trace warning about md5 deprecation
Date: Wed, 12 Oct 2016 07:25:46 +0000
Message-ID: <19334.c253139024@nixpkgs.nixlore.dev>
In-Reply-To: <19334@nixpkgs.nixlore.dev>
References: <19334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19334#issuecomment-253139024
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @globin @7c6f434c nixpkgs is now blocked due to all md5 packages: http://hydra.nixos.org/build/41815250/nixlog/1/raw

Hydra blocks on warnings? That's news to me… Does it block on all 
traces? I have just replaced `lib.warn` with `lib.info` to check.
