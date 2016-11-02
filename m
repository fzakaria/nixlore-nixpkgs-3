From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: darwin compatibility
Date: Wed, 02 Nov 2016 21:37:06 +0000
Message-ID: <19261.c258006727@nixpkgs.nixlore.dev>
In-Reply-To: <19261@nixpkgs.nixlore.dev>
References: <19261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19261#issuecomment-258006727
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor: While this patch works for me, something else will be required for general use. 

@LnL7 suggested (on IRC) that the build only works when Python is enabled, but making Python a required input is perhaps not strictly necessary so some extra tinkering with the build steps is needed.
