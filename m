From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: 18.14.9 -> 18.14.18
Date: Wed, 19 Dec 2018 01:19:57 +0000
Message-ID: <52345.c448433965@nixpkgs.nixlore.dev>
In-Reply-To: <52345@nixpkgs.nixlore.dev>
References: <52345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52345#issuecomment-448433965
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package itself seems fine, but the module breaks (obviously for a while now) as the package tries to log everything to `/var/log`. Currently working on a fix, I'll push it tomorrow :)
