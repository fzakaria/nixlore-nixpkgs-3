From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] wget: disable feature responsible for CVE-2018-20483
Date: Tue, 29 Jan 2019 02:43:55 +0000
Message-ID: <52979.c458386124@nixpkgs.nixlore.dev>
In-Reply-To: <52979@nixpkgs.nixlore.dev>
References: <52979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52979#issuecomment-458386124
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr it might be, but upstream's decision was to implement both fixes as part of their security release, which is why I also decided to do both here. It seems like upstream is basically saying that this was a misfeature in the first place to have enabled by default.

I don't use 18.09 on any of my systems and this has been dragging on for a while -- closing because I don't really want to spend more time on this. Feel free to pick this up.
