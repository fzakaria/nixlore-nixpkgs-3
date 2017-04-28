From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: Fix the xsession parameters
Date: Fri, 28 Apr 2017 17:42:03 +0000
Message-ID: <25138.c298061838@nixpkgs.nixlore.dev>
In-Reply-To: <25138@nixpkgs.nixlore.dev>
References: <25138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25138#issuecomment-298061838
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix "everything". I'll run some final tests and merge this in ~1-2h. If it doesn't cause any problems on `nixos-unstable` (I'll wait 1-2 weeks) I'll test this on `17.03` and backport it to stable if it doesn't cause any problems.
