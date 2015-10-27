From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: added darwin frameworks for stack and halive
Date: Tue, 27 Oct 2015 20:24:10 +0000
Message-ID: <10605.c151633139@nixpkgs.nixlore.dev>
In-Reply-To: <10605@nixpkgs.nixlore.dev>
References: <10605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10605#issuecomment-151633139
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's related to fsnotify for filesystem changes. I thought only halive depended on that but it looks like stack does swell (must have looked over it). I should probably fix it for that package.
