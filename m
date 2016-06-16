From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: fix the wheel package
Date: Thu, 16 Jun 2016 09:26:22 +0000
Message-ID: <16267.c226434267@nixpkgs.nixlore.dev>
In-Reply-To: <16267@nixpkgs.nixlore.dev>
References: <16267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16267#issuecomment-226434267
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. Let's add a comment to the `--ignore-installed` flags why it's there and merge this. At the same time I'd add a way to disable the conflict detection, this was requested before.
