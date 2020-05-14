From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2Packages.nixpart0 doesn't build
Date: Thu, 14 May 2020 21:18:36 +0000
Message-ID: <86403.c628891971@nixpkgs.nixlore.dev>
In-Reply-To: <86403@nixpkgs.nixlore.dev>
References: <86403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86403#issuecomment-628891971
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I've collected build fixes in:

- https://github.com/pbogdan/nixpkgs/tree/nixpart0 (for master)
- https://github.com/pbogdan/nixpkgs/tree/nixpart0-2003 (for 20.03)

Unfortunately the more I started digging into this the less confidence I have in any of this actually working at all… If it's used for relatively simple bootstraping then it _might_ be OK. I'm not however going to spend more time working on this but perhaps the fixes above might be of some use to someone.
