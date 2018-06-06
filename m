From: "gbuisson" <gbuisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various nixos/gitlab fixes
Date: Wed, 06 Jun 2018 10:34:51 +0000
Message-ID: <41495.c395022920@nixpkgs.nixlore.dev>
In-Reply-To: <41495@nixpkgs.nixlore.dev>
References: <41495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41495#issuecomment-395022920
X-GitHub-Login: gbuisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that can help, I noticed gitaly isn't working to import repos because it seems that rake is not bundled with it.
