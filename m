From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailpile: 0.4.1 -> 0.5.2
Date: Thu, 02 Mar 2017 00:17:24 +0000
Message-ID: <23058.c283515104@nixpkgs.nixlore.dev>
In-Reply-To: <23058@nixpkgs.nixlore.dev>
References: <23058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23058#issuecomment-283515104
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote to mailpile developers to ask about little clarification on that, here is what I've got:

> If you can, please remove 0.5.2 from NixOS. It is very buggy and
> has serious known security vulnerabilities.
> 
> There will be a release candidate for 1.0 sometime this year;
> until then I am asking the community to please NOT package
> Mailpile at all, as packages will give a false expectation of
> stability, will attract the wrong kind of user and will
> ultimately disappoint people.
> 
> I know that's not what people want to hear, but that's the
> current state of things.


So the question is, should we remove mailpile from nixos as it's not ready yet, or we want to keep it anyway (in this case I assume we should clearly communicate that this software is not ready to be used "in production"). What do you think people?
