From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mba6x_bl: init at 2016-02-12
Date: Sun, 06 Mar 2016 18:46:14 +0000
Message-ID: <13688.c192960082@nixpkgs.nixlore.dev>
In-Reply-To: <13688@nixpkgs.nixlore.dev>
References: <13688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13688#issuecomment-192960082
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a whole module for a temporary workaround feels kinda wrong. Does this bug also occur when the module isn't auto loaded (by blacklisting it) but loaded manually or does it always need to be loaded twice to work?
