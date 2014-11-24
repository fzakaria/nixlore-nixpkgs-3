From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: Check the content of colliding paths.
Date: Mon, 24 Nov 2014 16:34:59 +0000
Message-ID: <5096.c64221268@nixpkgs.nixlore.dev>
In-Reply-To: <5096@nixpkgs.nixlore.dev>
References: <5096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5096#issuecomment-64221268
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, never mind about the CUPS one, they **do** have different contents, actually. But I'd prefer to get out ignoreCollisions as much as possible, especially when it comes to the system path. So you _only_ get collisions/warnings about files which actually have different content and might be a real problem.
