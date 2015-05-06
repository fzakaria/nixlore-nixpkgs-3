From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docs: non-empty value -> true
Date: Wed, 06 May 2015 03:46:16 +0000
Message-ID: <7713.c99312731@nixpkgs.nixlore.dev>
In-Reply-To: <7713@nixpkgs.nixlore.dev>
References: <7713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7713#issuecomment-99312731
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. The documentation wasn't /wrong/, but it was being pedantically annoying. Sure, any value that evaluates to non-zero works, but it's quicker to parse and understand from a human perspective if we just tell them to use `true`, not to mention the conference of code style.
