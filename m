From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: 4.8.1 -> 4.8.2; apply XSAs
Date: Sun, 29 Oct 2017 09:48:33 +0000
Message-ID: <30896.c340249538@nixpkgs.nixlore.dev>
In-Reply-To: <30896@nixpkgs.nixlore.dev>
References: <30896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30896#issuecomment-340249538
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @NeQuissimus 👍

Some comments:
* We might not need XSA-233, because we are using oxenstored
* Similarly, XSA-235 and XSA-245 seem to only affect ARM

It's probably a good idea to apply them anyway. What would you say @grahamc?
