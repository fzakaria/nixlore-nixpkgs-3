From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Thu, 28 Jun 2018 10:07:34 +0000
Message-ID: <42269.c400984249@nixpkgs.nixlore.dev>
In-Reply-To: <42269@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#issuecomment-400984249
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I applied 1f50c87c83d0c46a11d44958f59bd408db74bbc2 onto nixos-18.03-small and rebooted. It worked, the pool (consisting of 24 devices) was cleanly imported.
