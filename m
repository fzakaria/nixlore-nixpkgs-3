From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Pantheon use mutter334
Date: Tue, 24 Mar 2020 07:17:19 +0000
Message-ID: <73906.c603069390@nixpkgs.nixlore.dev>
In-Reply-To: <73906@nixpkgs.nixlore.dev>
References: <73906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73906#issuecomment-603069390
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay, everything seems to be fixed upstream and we just need to port over https://github.com/elementary/gala/pull/754 for https://github.com/elementary/greeter/issues/382. I probably can keep it a 3.34 because in 3.36 there's likely missing components.
