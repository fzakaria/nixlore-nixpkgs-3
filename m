From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: add default php.ini
Date: Fri, 29 Apr 2016 01:27:28 +0000
Message-ID: <15018.c215607612@nixpkgs.nixlore.dev>
In-Reply-To: <15018@nixpkgs.nixlore.dev>
References: <15018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15018#issuecomment-215607612
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a declarative interface for `/etc/php.ini` somewhere or is it expected that users know how to use `environment.etc` directly? Previously, one could do `phpIni = writeText "php.ini" "my-awesome-init-stuff"` easily within the service module config, but now one has to modify the environment. Seems like a downgrade to me.

Anyway, I don't use PHP, so if the new approach is satisfactory, I'm all for it.
