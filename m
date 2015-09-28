From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift-gtk: Can't find GTK
Date: Mon, 28 Sep 2015 18:37:32 +0000
Message-ID: <10097.c143837402@nixpkgs.nixlore.dev>
In-Reply-To: <10097@nixpkgs.nixlore.dev>
References: <10097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10097#issuecomment-143837402
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine for me... until run in a separate `nix-shell`. Welp. I'll see if adding `gtk` and friends to `PYTHONPATH` fixes that.
