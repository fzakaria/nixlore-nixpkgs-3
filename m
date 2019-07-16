From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Also allow imagemagick dependency when using withNS
Date: Tue, 16 Jul 2019 18:16:54 +0000
Message-ID: <64901.c511928508@nixpkgs.nixlore.dev>
In-Reply-To: <64901@nixpkgs.nixlore.dev>
References: <64901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64901#issuecomment-511928508
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does ```(image-type-available-p 'imagemagick)``` work correctly? I'm getting nil even on X11/Linux right now, not sure why though.
