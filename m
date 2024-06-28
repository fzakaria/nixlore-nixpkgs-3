From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audit.log rotation
Date: Fri, 28 Jun 2024 16:05:02 +0000
Message-ID: <44059.c2197238941@nixpkgs.nixlore.dev>
In-Reply-To: <44059@nixpkgs.nixlore.dev>
References: <44059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44059#issuecomment-2197238941
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried setting up [`logrotate`](https://search.nixos.org/options?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=services.logrotate) but set it to a week and don't know if it'll work yet.

great, let's see what happens

did you use `SIGHUP` as described by the upstream documentation? 

> I don't know how easy it is but adding a simple Wiki page on how to setup `auditd` with `logrotate` could be an idea?

fantastic idea! are you willing to put your findings on http://wiki.nixos.org/?
