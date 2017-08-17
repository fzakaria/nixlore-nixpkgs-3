From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-open in plasma5 fails when multiple desktop files for the same firefox exist and some are invalid
Date: Thu, 17 Aug 2017 07:31:59 +0000
Message-ID: <24316.c322992163@nixpkgs.nixlore.dev>
In-Reply-To: <24316@nixpkgs.nixlore.dev>
References: <24316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24316#issuecomment-322992163
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RonnyPfannschmidt Can you confirm this works correctly now ? Firefox should not produce multiple .desktop files anymore. You may need to remove the old .desktop files beforehand.
