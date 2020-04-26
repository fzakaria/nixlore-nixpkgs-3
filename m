From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: 7.2.0 -> 7.3.0
Date: Sun, 26 Apr 2020 20:16:55 +0000
Message-ID: <84080.c619618721@nixpkgs.nixlore.dev>
In-Reply-To: <84080@nixpkgs.nixlore.dev>
References: <84080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84080#issuecomment-619618721
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> It's not only about "what changed", but also because it makes `git
>> revert`, `git blame` and `git bisect` less useful. So that's why
>> usually in development it's considered as a bad practice.
>
> "usually" is quite the weasel word.
>
> I don't see how it meaningfully interferes with revert or bisect, and
> blame takes -w to ignore whitespace.

I'd like to apologise for this comment.  It was unnecessarily rude.  I
was feeling upset at the time for other reasons, and I shouldn't have
taken it out on you.  I'm sorry.
