From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test: set machines fqdn in /etc/hosts
Date: Tue, 18 Dec 2018 06:24:37 +0000
Message-ID: <51661.r185921051@nixpkgs.nixlore.dev>
In-Reply-To: <51661@nixpkgs.nixlore.dev>
References: <51661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51661#pullrequestreview-185921051
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@grahamcofborg test kubernetes.dns kubernetes.rbac

These are the only tests that are currently affected by this, because all other tests do not set `networking.domain`.

Reviewed-by: aszlig <aszlig@users.noreply.github.com>
