From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No such file or directory for dependency
Date: Sat, 19 Nov 2016 19:34:13 +0000
Message-ID: <20555.c261734531@nixpkgs.nixlore.dev>
In-Reply-To: <20555@nixpkgs.nixlore.dev>
References: <20555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20555#issuecomment-261734531
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something wrong around nix daemon, most likely (running as root bypasses it).
