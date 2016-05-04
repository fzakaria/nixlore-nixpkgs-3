From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews missing, needed for exchange support
Date: Wed, 04 May 2016 08:22:10 +0000
Message-ID: <12847.c216781097@nixpkgs.nixlore.dev>
In-Reply-To: <12847@nixpkgs.nixlore.dev>
References: <12847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12847#issuecomment-216781097
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How big is EWS? Maybe we can just build it _with_ evolution-data-server? That is, build both at the same time and store in the same nix store path.

I guess making EWS work in a separate store path requires patching it, something we can do later as an optimization.
