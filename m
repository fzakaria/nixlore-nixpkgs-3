From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default fonts configuration not working
Date: Thu, 09 Jun 2016 13:36:35 +0000
Message-ID: <16026.c224896484@nixpkgs.nixlore.dev>
In-Reply-To: <16026@nixpkgs.nixlore.dev>
References: <16026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16026#issuecomment-224896484
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, maybe we have the configuration wrong? Try making it work with `$XDG_CONFIG_HOME/fontconfig/fonts.conf` (it's a user-wise configuration file which should have higher priority than system ones).
