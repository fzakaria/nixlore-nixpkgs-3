From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A function to compose overlays?
Date: Thu, 18 Jan 2018 14:41:05 +0000
Message-ID: <33258.c358666263@nixpkgs.nixlore.dev>
In-Reply-To: <33258@nixpkgs.nixlore.dev>
References: <33258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33258#issuecomment-358666263
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @copumpkin @volth, why is there `lib.map` that’s also trivial to define using fold? (ﾉ^_^)ﾉ

Adding documentation is probably even more work than adding the function.

But, I guess, the real question is why that `lib.composeExtensions` function takes a pair and not a list. :thinking: Why is that *more* useful in declaring an operating system? If I want to compose just two, there are… 2-element lists available out there?
