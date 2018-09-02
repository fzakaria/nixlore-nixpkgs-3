From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Fix reload of user units for users of fish shell
Date: Sun, 02 Sep 2018 16:22:01 +0000
Message-ID: <45932.c417942126@nixpkgs.nixlore.dev>
In-Reply-To: <45932@nixpkgs.nixlore.dev>
References: <45932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45932#issuecomment-417942126
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for fixing this, I'm sorry that my change broke your setup!
However, as propsed in #45897 we might want to use a dedicated shell rather than supporting multiple shells.
