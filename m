From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchers: use a meaningful name
Date: Fri, 21 Jun 2019 10:58:45 +0000
Message-ID: <63596.c504385517@nixpkgs.nixlore.dev>
In-Reply-To: <63596@nixpkgs.nixlore.dev>
References: <63596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63596#issuecomment-504385517
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we explicitly moved to `source` to prevent variation between various fetchers and spurious rebuilds. See c3255fe8ec326d2c8fe9462d49ed83aa64d3e68f and https://github.com/NixOS/nix/commit/65b5f177b5fbb1b0778ede047a13a3cee9c59cfe.
