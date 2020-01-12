From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] gitea: 1.9.6 -> 1.10.1
Date: Sun, 12 Jan 2020 12:17:28 +0000
Message-ID: <73741.c573409438@nixpkgs.nixlore.dev>
In-Reply-To: <73741@nixpkgs.nixlore.dev>
References: <73741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73741#issuecomment-573409438
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But that might not be the case if you skip major-ish versions like going from 1.9.x to 1.11.x (which already has an RC out) might not work automatically.

Even that should usually work, it's just not tested and midght break something. But each version has all migrations for all past versions included.
