From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc.withPackages: amend the derviation name
Date: Wed, 16 Nov 2016 16:06:38 +0000
Message-ID: <20463.c260986899@nixpkgs.nixlore.dev>
In-Reply-To: <20463@nixpkgs.nixlore.dev>
References: <20463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20463#issuecomment-260986899
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember vaguely thinking about some use-case this change would break, i.e. some code uses the compiler's `$name` to compute its library installation paths, etc., and that won't work if the compiler is called differently. I just cannot remember where exactly that happened. :disappointed:
