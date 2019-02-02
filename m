From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: account for mount points & devices with spaces & tabs in the name
Date: Sat, 02 Feb 2019 17:26:02 +0000
Message-ID: <50234.c459982757@nixpkgs.nixlore.dev>
In-Reply-To: <50234@nixpkgs.nixlore.dev>
References: <50234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50234#issuecomment-459982757
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau created a folder on my drive with a tab in the name, mounted something tot it, and ran nixos-generate-config.pl - the script picked up the new mount point and wrote out the proper entry.
