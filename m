From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.matomo: port to python
Date: Sun, 01 Dec 2019 12:07:51 +0000
Message-ID: <74756.c560099548@nixpkgs.nixlore.dev>
In-Reply-To: <74756@nixpkgs.nixlore.dev>
References: <74756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74756#issuecomment-560099548
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gist.github.com/Kiwi/48e8160134ed08164923d32594dd3298

I'm wondering if it might not be better to have it more like in this gist (but I can't figure out how to keep it DRY right now so probably not like *that* but to have 2 VMs) because the way I did it originally I didn't realize was only creating 1VM and which is then reused between the different versions...which will cause problems. I've already been encountering them. :|

I also have a setup now that I've gone through the install of that other PR I had to show that nothing anyone was worried about had happened... (which is good, since I've been using it for a while...)
