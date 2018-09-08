From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.5.1 -> 3.6.0
Date: Sat, 08 Sep 2018 11:38:41 +0000
Message-ID: <46242.c419635586@nixpkgs.nixlore.dev>
In-Reply-To: <46242@nixpkgs.nixlore.dev>
References: <46242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46242#issuecomment-419635586
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in https://matomo.org/changelog/matomo-3-6-0/ , this contains critical security updates and should be applied as soon as possible.
Depending on the schedule for 18.09 (I don't know when it's expected), this might even need to be backported to 18.03.
That said, I don't have access to my testing machine for two weeks. Looks like this should not break anything for us, though. @alphor may I ask you to take a look?
