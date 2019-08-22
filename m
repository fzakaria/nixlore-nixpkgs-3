From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: provide selected session to custom session
Date: Thu, 22 Aug 2019 14:32:29 +0000
Message-ID: <67260.c523932164@nixpkgs.nixlore.dev>
In-Reply-To: <67260@nixpkgs.nixlore.dev>
References: <67260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67260#issuecomment-523932164
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this change is most useful with a corresponding change in `home-manager` (actually using the forwarded arguments), that I will submit if this PR is accepted. It is also useful for those who use custom `.Xsession` scripts.
