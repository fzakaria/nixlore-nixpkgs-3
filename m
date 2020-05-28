From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php package does not consider anymore /etc/php.d/xxx.ini
Date: Thu, 28 May 2020 22:44:04 +0000
Message-ID: <89011.c635646998@nixpkgs.nixlore.dev>
In-Reply-To: <89011@nixpkgs.nixlore.dev>
References: <89011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89011#issuecomment-635646998
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu Yep, `buildEnv` really should just keep them active when `extensions` is left unspecified. I opened a pr to fix this (#89132).
