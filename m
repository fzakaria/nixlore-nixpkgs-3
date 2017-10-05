From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing NixOS to replace Ubuntu
Date: Thu, 05 Oct 2017 09:46:43 +0000
Message-ID: <30119.c334415505@nixpkgs.nixlore.dev>
In-Reply-To: <30119@nixpkgs.nixlore.dev>
References: <30119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30119#issuecomment-334415505
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you think in terms of installing from a separate boot media, I guess the answer is «installer doesn't mount unmounted stuff, and it expects the user to prepare and mount all the needed partitions before installation» (so, just don't mount `/home/` if you want to be sure)
