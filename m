From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ELK: 5.6.1 -> 5.6.5 & add ELK 6.1.0
Date: Thu, 21 Dec 2017 19:15:07 +0000
Message-ID: <32822.c353433997@nixpkgs.nixlore.dev>
In-Reply-To: <32822@nixpkgs.nixlore.dev>
References: <32822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32822#issuecomment-353433997
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The index level settings are no longer supported in the elasticsearch config, so we might want to remove them from the extraConf example.
