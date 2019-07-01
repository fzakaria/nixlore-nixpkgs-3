From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phpfpm: add options
Date: Mon, 01 Jul 2019 11:42:28 +0000
Message-ID: <63962.c507229981@nixpkgs.nixlore.dev>
In-Reply-To: <63962@nixpkgs.nixlore.dev>
References: <63962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63962#issuecomment-507229981
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin Setting global php options is what you removed from your last PR. Now you are adding it back.

I understand how to use tcp connection I'm just curious why you would do that when socket is faster. What benefit do you get from using tcp instead of socket in this example?
