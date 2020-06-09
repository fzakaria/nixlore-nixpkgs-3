From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2Packages.nixpart0 doesn't build
Date: Tue, 09 Jun 2020 00:30:10 +0000
Message-ID: <86403.c640957723@nixpkgs.nixlore.dev>
In-Reply-To: <86403@nixpkgs.nixlore.dev>
References: <86403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86403#issuecomment-640957723
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's now a 100 USD bounty

Make that 200 USD.

> I'm not however going to spend more time working on this but perhaps the fixes above might be of some use to someone.

@pbogdan This worked for me, with your patches I could use nixops again and partition our Hetzner server. If you're happy to PR that into nixpkgs (with backport to 20.03), I'd count that as bounty fulfillment.

Alternatively, making nixops+hetzner it work with newer nixpart would also do it.
