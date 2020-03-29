From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Ignore error of symlink
Date: Sun, 29 Mar 2020 14:54:20 +0000
Message-ID: <83605.c605649070@nixpkgs.nixlore.dev>
In-Reply-To: <83605@nixpkgs.nixlore.dev>
References: <83605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83605#issuecomment-605649070
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `-f` is added we definitely need a (commented) explanation of what happens when multiple sources provide the same file (the last one will win), and why that makes sense.

Is it correct that there _should_ be such conflicts in the first place?
