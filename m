From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nix packages for plugins for Jenkins + allow using them in the service config.
Date: Mon, 01 Feb 2016 16:35:47 +0000
Message-ID: <12743.c178059279@nixpkgs.nixlore.dev>
In-Reply-To: <12743@nixpkgs.nixlore.dev>
References: <12743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12743#issuecomment-178059279
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't the hash change when a plugin gets updated, since it points to the latest version? I think it should use fixed versions if possible.
