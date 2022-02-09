From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd: Fixed to include/use modprobe config files
Date: Wed, 09 Feb 2022 15:30:54 +0000
Message-ID: <54891.c1033886115@nixpkgs.nixlore.dev>
In-Reply-To: <54891@nixpkgs.nixlore.dev>
References: <54891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54891#issuecomment-1033886115
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing since https://github.com/NixOS/nixpkgs/pull/145013 has been merged
`boot.extraModprobeConfig` need to be duplicated into `boot.initrd.extraModprobeConfig`.
