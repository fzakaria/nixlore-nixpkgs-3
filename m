From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: set r-x group permissions on /var/log/journal
Date: Tue, 07 Feb 2017 09:36:44 +0000
Message-ID: <22503.c277947081@nixpkgs.nixlore.dev>
In-Reply-To: <22503@nixpkgs.nixlore.dev>
References: <22503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22503#issuecomment-277947081
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice the comment. I think it may be broken because we remove several dependencies of `systemd-tmpfiles` to fix something inside NixOps. See also https://github.com/NixOS/nixpkgs/issues/4825.
