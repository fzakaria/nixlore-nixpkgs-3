From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 6.4.2 -> 6.4.4
Date: Sat, 19 Dec 2026 05:35:42 +0000
Message-ID: <604038.c7861674867@nixpkgs.nixlore.dev>
In-Reply-To: <604038@nixpkgs.nixlore.dev>
References: <604038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604038#issuecomment-7861674867
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please backport it to 26.11? Thanks

Thanks for reminding me. I thought I added the label to trigger the backport, but apparently not. 

The plan is to backport patch releases. Swift 6.5 will only be in 27.05, but all 6.4.x updates should be backported (and so on).
