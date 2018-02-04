From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Sun, 04 Feb 2018 21:06:04 +0000
Message-ID: <34387.c362939626@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362939626
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure but since you're looking for reasons mtimes might be touched in giac, [this looks like it touches every file in giac](https://github.com/NixOS/nixpkgs/blob/b223662ad1d73cff52239d23176cf557a6822f40/pkgs/applications/science/math/sage/spkg-giac.patch) which seems.. possibly related? :)
