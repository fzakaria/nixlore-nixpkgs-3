From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] https-dns-proxy: init at unstable-20200419
Date: Wed, 11 Mar 2020 11:09:00 +0000
Message-ID: <81365.c597572226@nixpkgs.nixlore.dev>
In-Reply-To: <81365@nixpkgs.nixlore.dev>
References: <81365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81365#issuecomment-597572226
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can definitely follow your line of thinking but I will argue that making things accessible beats being "ideologically pure" and that it's better to give people something that works out of the box with relatively sane defaults. I mean, why even provide this considering everybody should be using tor? So what I will do is this: 1. change the PR to allow people to specify the upstream servers 2. expand on the description using the link you provided to inform people about the consequence of their choice of upstream provider If someone just does 'enable = true;' things will work. If somebody such as yourself wants to use a specific upstream, that will work too. Everybody is happy, kittens will sing and free money all around.

ok
