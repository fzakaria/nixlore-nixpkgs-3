From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Fetch sources
Date: Sat, 17 Feb 2018 23:11:14 +0000
Message-ID: <34755.c366478373@nixpkgs.nixlore.dev>
In-Reply-To: <34755@nixpkgs.nixlore.dev>
References: <34755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34755#issuecomment-366478373
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I have a better idea for both here and my PR: I will implement `attrByName`, which would be like `attrByPath` but without the path. This is what @zimbatm actually wants, and what I need to make my `src`s pretty. Gone hacking.
