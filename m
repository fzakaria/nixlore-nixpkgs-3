From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Fri, 03 Jan 2025 15:39:05 +0000
Message-ID: <83770.c2569430417@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-2569430417
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the jabref code as of v5.15, I don't see anything that might try to start a PostgreSQL server. Do you have a WIP implementation and/or error message? If yes, can you please open a different issue, since I believe if jabref indeed is starting a PostgreSQL instance, we need to instead patch jabref to set a different Unix domain socket path.

https://github.com/linsui/nixpkgs/commit/4a3d308ffb4e587834a1176154e4549c29e9fbff I would prefer to fix this bug instead of patching jabref to work with a bug. This doesn't work yet. Maybe the makeWrapper also has bug. :facepalm:
