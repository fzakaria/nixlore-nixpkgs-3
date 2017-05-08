From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Symlink available commands to bin
Date: Mon, 08 May 2017 21:59:38 +0000
Message-ID: <25322.c300003094@nixpkgs.nixlore.dev>
In-Reply-To: <25322@nixpkgs.nixlore.dev>
References: <25322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25322#issuecomment-300003094
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, @matthewbauer meant you should place the interpreter inplace of `$bin`: ex.: `#!/usr/bin/env bash`, `#!/usr/bin/env php` or `#!/usr/bin/env python`
