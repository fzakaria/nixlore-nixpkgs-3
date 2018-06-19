From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs NIX_PATH issue?
Date: Tue, 19 Jun 2018 17:29:27 +0000
Message-ID: <42131.c398480740@nixpkgs.nixlore.dev>
In-Reply-To: <42131@nixpkgs.nixlore.dev>
References: <42131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42131#issuecomment-398480740
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks! Looks like the cause. Right now I just store temporary before loading layers, and restore it after loading the layers.
