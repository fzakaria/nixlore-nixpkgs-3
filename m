From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx -t -c: default configuration configured to write to read-only fs
Date: Sun, 22 Dec 2019 12:24:23 +0000
Message-ID: <34378.c568257488@nixpkgs.nixlore.dev>
In-Reply-To: <34378@nixpkgs.nixlore.dev>
References: <34378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34378#issuecomment-568257488
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst this issue is about the default `nginx`' config file pointing to a read-only location.

I'll comment in https://github.com/NixOS/nixpkgs/pull/56255 to keep this one focused.
