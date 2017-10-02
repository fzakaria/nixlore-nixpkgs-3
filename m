From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gogs: avoid creating symlinks each run
Date: Mon, 02 Oct 2017 20:46:34 +0000
Message-ID: <30030.c333659933@nixpkgs.nixlore.dev>
In-Reply-To: <30030@nixpkgs.nixlore.dev>
References: <30030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30030#issuecomment-333659933
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While for NixOS this seems fine, I'm not sure how this plays out on non-NixOS machines. Before one could run gogs from any directory (with the downside of symlink-creation.) I think this might not work anymore after this change.
