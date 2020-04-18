From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Sat, 18 Apr 2020 19:40:07 +0000
Message-ID: <62314.r395944839@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#pullrequestreview-395944839
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was able to build gnat6 and gnat9 on a machine with very high core count. I have previously looked at the changes while rebasing. I also tried to implement the suggestion by @flokli to use a different bootstrap compiler, but it was not successful and I would like to postpone this improvement to a later PR.

If there are no new concerns I will merge this next week.

Reviewed-by: ghost <ghost@users.noreply.github.com>
