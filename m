From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 09 Feb 2020 02:11:33 +0000
Message-ID: <77578.c583796556@nixpkgs.nixlore.dev>
In-Reply-To: <77578@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#issuecomment-583796556
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok it was super difficult to figure out, but I got the DNS-01 challenge test working. However in doing this I've somehow broken the test for b.example.com and I'm not sure how. Would someone else be able to take a look at it(@arianvp)?
