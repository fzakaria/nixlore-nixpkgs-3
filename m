From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd service: Move mutable configs to /var
Date: Fri, 15 Jan 2016 18:01:55 +0000
Message-ID: <11809.c172036920@nixpkgs.nixlore.dev>
In-Reply-To: <11809@nixpkgs.nixlore.dev>
References: <11809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11809#issuecomment-172036920
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've merged this since this makes libvirt actually work in a reasonable way, but I'd prefer a declarative config but this can be done similar to the config in the wpa_supplicant module so that users can choose between declarative and stateful config.
