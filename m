From: "nuxeh" <nuxeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] domoticz: init at 2020.2
Date: Sat, 02 May 2020 11:59:48 +0000
Message-ID: <86404.c622942648@nixpkgs.nixlore.dev>
In-Reply-To: <86404@nixpkgs.nixlore.dev>
References: <86404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86404#issuecomment-622942648
X-GitHub-Login: nuxeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it seems quite difficult to emit binaries to `$out/bin` etc, since at runtime the binary depends on static files existing in the same directory the binary is run from, and I can't currently find a way to configure it to find the static files it needs, packaging them in  `$out/share/domoticz` for example.
