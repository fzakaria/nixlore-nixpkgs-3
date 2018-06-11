From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat service: fix webapps default option
Date: Mon, 11 Jun 2018 09:29:58 +0000
Message-ID: <40657.c396181159@nixpkgs.nixlore.dev>
In-Reply-To: <40657@nixpkgs.nixlore.dev>
References: <40657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40657#issuecomment-396181159
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @andir for catching this and your fix. Applied in 93cbb9b72fed5076d4d0038f14625be4debde255 and 19d04024ff100e7ba3d5c373a98fd39f936bed1a .
This option probably needs a longer description including an explanation of how the default value is derived. The current description text doesn't fit well anyway (it's a list of packages, not WAR files or directories).
