From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: fix helper script paths
Date: Sun, 19 Jan 2020 01:46:09 +0000
Message-ID: <77993.c575956775@nixpkgs.nixlore.dev>
In-Reply-To: <77993@nixpkgs.nixlore.dev>
References: <77993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77993#issuecomment-575956775
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of the other scripts in `lib/rpm` look like they'd be useless on NixOS. But I guess this is enough to make those specific utilities work ok on macOS.
