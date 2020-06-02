From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling plymouth hides ZFS password prompt
Date: Tue, 02 Jun 2020 15:46:35 +0000
Message-ID: <44965.c637637935@nixpkgs.nixlore.dev>
In-Reply-To: <44965@nixpkgs.nixlore.dev>
References: <44965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44965#issuecomment-637637935
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe https://github.com/NixOS/nixpkgs/pull/88789 will fix this once it's merged. I just rebooted my system and found that I was not using that branch, because there was no prompt and I had to blindly enter my password. However, using that branch, I was prompted for my password via plymouth as one would hope/expect.
