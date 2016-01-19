From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 15:55:40 +0000
Message-ID: <12474.c172897020@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172897020
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin @nathan7 from NixOS perspective it doesn't really matter. What matters is, what does the invoked shell script expect. I'm sure you'll find software that doesn't work with either of solutions.

We're very much GNU based and I'd prefer it says this way (especially compared to ad-hoc solutions tested with "works for me").

I do think it's great value if `/bin/sh` and `/usr/bin/env` are pluggable for adventurous folks needing flexibility.
