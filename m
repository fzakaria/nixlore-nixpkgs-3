From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container does not start after switching to 16.03
Date: Sat, 02 Apr 2016 14:54:54 +0000
Message-ID: <14381.c204729080@nixpkgs.nixlore.dev>
In-Reply-To: <14381@nixpkgs.nixlore.dev>
References: <14381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14381#issuecomment-204729080
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on `16.09pre79966.530f599 (Flounder)` and your exact container definition works for me.
I wonder if it is something that is in master but not 16.03.
However, I do not think your container is going to work just like that. Firefox will need a display, I think.
