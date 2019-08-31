From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [19.03] gitlab 12.1.6 -> 2.2.3
Date: Sat, 31 Aug 2019 17:27:56 +0000
Message-ID: <67773.c526850176@nixpkgs.nixlore.dev>
In-Reply-To: <67773@nixpkgs.nixlore.dev>
References: <67773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67773#issuecomment-526850176
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's close this until https://github.com/NixOS/nixpkgs/pull/67770 is ready.

I restricted `meta.platforms` to `platforms.linux` on all gitlab server components and pushed a rebased version there.
