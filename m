From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-cobol: init at 2.0rc-2
Date: Tue, 09 May 2017 10:18:57 +0000
Message-ID: <25634.c300122702@nixpkgs.nixlore.dev>
In-Reply-To: <25634@nixpkgs.nixlore.dev>
References: <25634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25634#issuecomment-300122702
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for noticing, copypasta of changing the source to use sourceforge mirror.

For some reason there was a problem with the sourceforge mirror returning a different hash for the sources at every invocation of `nix-build` so I changed the source back to not use the mirror.
