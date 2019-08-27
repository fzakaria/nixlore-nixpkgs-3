From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Add suspend-then-hibernate units
Date: Tue, 27 Aug 2019 06:12:29 +0000
Message-ID: <67487.r279973174@nixpkgs.nixlore.dev>
In-Reply-To: <67487@nixpkgs.nixlore.dev>
References: <67487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67487#pullrequestreview-279973174
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested and works like a charm (after manually restarting systemd-logind, though, but I don't think this is a problem with the PR).

Reviewed-by: herrwiese <herrwiese@users.noreply.github.com>
