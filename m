From: "SlothOfAnarchy" <SlothOfAnarchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/znapzend: Use generic mbuffer path
Date: Fri, 08 May 2020 17:40:45 +0000
Message-ID: <87280.c625933420@nixpkgs.nixlore.dev>
In-Reply-To: <87280@nixpkgs.nixlore.dev>
References: <87280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87280#issuecomment-625933420
X-GitHub-Login: SlothOfAnarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original version also wouldn't have worked with other operating systems. I don't think this can work at all between NixOS and non-NixOS systems because the specified mbuffer path is used both on the source and target system. If we set something like `/usr/bin/mbuffer`, we will not have that available on NixOS.
