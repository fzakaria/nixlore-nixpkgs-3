From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gvfs: Add TLS support
Date: Tue, 01 Jan 2019 11:31:27 +0000
Message-ID: <53016.c450723624@nixpkgs.nixlore.dev>
In-Reply-To: <53016@nixpkgs.nixlore.dev>
References: <53016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53016#issuecomment-450723624
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this also fixes davs:// URLs in nautilus, which I would like to use with nextcloud. So +2 for backport. (I remember using davs:// before, in earlier NixOS releases, so I actually think this is a regression.)
