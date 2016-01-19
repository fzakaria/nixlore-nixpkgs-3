From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 16:45:08 +0000
Message-ID: <12474.c172913145@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172913145
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti agree, and I think we're all roughly aligned with the path forward:
1. Someone makes a PR to add the options for repointing the activation script symlinks to other locations
2. @nathan7 submits their env-friendly as a regular package which he can then point the new NixOS config options at
3. We amend the documentation to clarify that we aren't committing to /usr/bin/env being coreutils
4. ???
5. Profit
