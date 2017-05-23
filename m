From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't run ("libGL error: failed to load driver: swrast")
Date: Tue, 23 May 2017 14:41:37 +0000
Message-ID: <25957.c303419962@nixpkgs.nixlore.dev>
In-Reply-To: <25957@nixpkgs.nixlore.dev>
References: <25957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25957#issuecomment-303419962
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`.local/share/Steam` is 0700, but `Steam/bootstrap.tar.xz` is 0444
