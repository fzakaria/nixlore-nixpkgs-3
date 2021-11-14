From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue: minor cleanups
Date: Sun, 14 Nov 2021 00:35:24 +0000
Message-ID: <72281.c968181494@nixpkgs.nixlore.dev>
In-Reply-To: <72281@nixpkgs.nixlore.dev>
References: <72281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72281#issuecomment-968181494
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, the `ExecStart` attribute still uses the system shell (bash).
