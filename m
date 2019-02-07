From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.assimulo: init at 3.0 [WIP] [Help needed]
Date: Thu, 07 Feb 2019 18:38:24 +0000
Message-ID: <55408.c461546194@nixpkgs.nixlore.dev>
In-Reply-To: <55408@nixpkgs.nixlore.dev>
References: <55408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55408#issuecomment-461546194
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason I don't know, `dist` directory seems to be under `build`. So I'll just move it from there. No idea why this is happening but it seems to solve this issue I'm having.

Now it fails on check phase, but I'll continue on that.
