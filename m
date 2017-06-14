From: "vaartis" <vaartis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Bugzilla
Date: Wed, 14 Jun 2017 20:25:22 +0000
Message-ID: <26546.c308547877@nixpkgs.nixlore.dev>
In-Reply-To: <26546@nixpkgs.nixlore.dev>
References: <26546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26546#issuecomment-308547877
X-GitHub-Login: vaartis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Also, aparently there is an error in httpd module, which breaks mod_perl. Somebody moved httpd modules into `pkgs.apacheHttpdPackages`, but did not update httpd service, it seems

mod_perl fix: #26579
