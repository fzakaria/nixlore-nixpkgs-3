From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome-4.0: Add optional hicolor-icon-theme for theme support
Date: Fri, 17 Feb 2017 18:38:53 +0000
Message-ID: <22888.c280731285@nixpkgs.nixlore.dev>
In-Reply-To: <22888@nixpkgs.nixlore.dev>
References: <22888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22888#issuecomment-280731285
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should just add `propagatedUserEnvPkgs = [ hicolor-icon-theme ];`? This would make `hicolor-icon-theme` to be installed in the environment when Awesome is installed automatically.
