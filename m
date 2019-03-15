From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vala updates
Date: Fri, 15 Mar 2019 18:30:35 +0000
Message-ID: <57709.c473396589@nixpkgs.nixlore.dev>
In-Reply-To: <57709@nixpkgs.nixlore.dev>
References: <57709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57709#issuecomment-473396589
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream usually supports three most recent branches so ideally, we would not keep more than these. 

Exactly, hence my confusion in us keeping more than these

> Personally, I would just keep the latest branch but elementary probably depends on the ancient version in Ubuntu LTS

They actually, at least recently, push fixes for any breakage that they notice will happen with the latest vala. Ubuntu LTS is at `0.40`  but we should be able to use `0.44` for Pantheon.

Only thing that could be a large annoyance is the "third party apps" are tested against `0.40` so they'll slowly break as the LTS goes by.
