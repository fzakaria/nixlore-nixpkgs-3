From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: dark mode css can be passed as argument
Date: Mon, 29 Apr 2019 05:49:10 +0000
Message-ID: <60375.c487457733@nixpkgs.nixlore.dev>
In-Reply-To: <60375@nixpkgs.nixlore.dev>
References: <60375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60375#issuecomment-487457733
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Slack package has a dark mode, but current CSS for dark mode is broken for "All threads".
> I add an optional argument to derivation for CSS url.
> Default CSS url is an old one, so it is backward compatible.

What do you mean it's broken? Does the default url not work anymore? If it doesn't work, we don't need to be backwards compatible.
