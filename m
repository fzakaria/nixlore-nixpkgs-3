From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx is restarted instead of reloaded on configuration changes
Date: Wed, 01 Jun 2016 20:39:50 +0000
Message-ID: <15906.c223117645@nixpkgs.nixlore.dev>
In-Reply-To: <15906@nixpkgs.nixlore.dev>
References: <15906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15906#issuecomment-223117645
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would that work exactly? Can one part of an derivation be executed as noChroot? If it's an option for Nginx (`services.nginx.checkConfiguration = true;`) it might be hacky, but it would be an improvement already.
