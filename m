From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] GNOME: 3.22 -> 3.24
Date: Wed, 28 Jun 2017 23:40:15 +0000
Message-ID: <26879.c311821740@nixpkgs.nixlore.dev>
In-Reply-To: <26879@nixpkgs.nixlore.dev>
References: <26879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26879#issuecomment-311821740
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at it and it seems pretty boring to me, which is a good thing. 

One way to improve the quality of the release would be to write automated tests that actually use the applications, which is just a suggestion, not something that would have to be part of this. Before this gets committed into an actual future release, I'd like to see independent verification of someone testing whatever Gnome apps they use, to see that it won't break everything.
