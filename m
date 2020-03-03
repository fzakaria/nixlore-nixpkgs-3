From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] https-dns-proxy: init at unstable-20200419
Date: Tue, 03 Mar 2020 11:55:14 +0000
Message-ID: <81365.c593913783@nixpkgs.nixlore.dev>
In-Reply-To: <81365@nixpkgs.nixlore.dev>
References: <81365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81365#issuecomment-593913783
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   I would not add any provider option at all. I think users should educate
>   themselves, where they sent all their DNS queries too.

I can definitely follow your line of thinking but I will argue that making things accessible beats being "ideologically pure" and that it's better to give people something that works out of the box with relatively sane defaults.

I mean, why even provide this considering everybody should be using tor?

So what I will do is this:

1. change the PR to allow people to specify the upstream servers
2. expand on the description using the link you provided to inform people about the consequence of their choice of upstream provider

If someone just does 'enable = true;' things will work. If somebody such as yourself wants to use a specific upstream, that will work too.

Everybody is happy, kittens will sing and free money all around.
