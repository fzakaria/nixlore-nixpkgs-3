From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: disable parallel building
Date: Sat, 22 Dec 2018 04:12:02 +0000
Message-ID: <52597.c449543641@nixpkgs.nixlore.dev>
In-Reply-To: <52597@nixpkgs.nixlore.dev>
References: <52597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52597#issuecomment-449543641
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just reproduced this failure on x86_64. It seems to be happening consistently now on my build server. The machine has `max-jobs = 8` and `cores = 8`.
