From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Teamspeak 3: Add server package + service module
Date: Sat, 05 Apr 2014 18:51:00 +0000
Message-ID: <2056.c39647344@nixpkgs.nixlore.dev>
In-Reply-To: <2056@nixpkgs.nixlore.dev>
References: <2056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2056#issuecomment-39647344
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shados I'm personally generally against adding configurability that doesn't provide any particular utility to end-users, as it just results in complexity and extra use cases to maintain, as well as confusion on the part of the user (if I was adding teamspeak and I saw the option to set the user, I would wonder why that option exists and whether I knew how to set it properly for my use case). But YMMV, we can merge this without removing that if you want it there.
