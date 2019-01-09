From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.083.1 -> 2.084.0, dub: 1.12.1 -> 1.13.0, dtools: 2.083.1 -> 2.084.0, Literate: 2018-12-23 -> 2019-01-08
Date: Wed, 09 Jan 2019 07:10:50 +0000
Message-ID: <53666.c452594692@nixpkgs.nixlore.dev>
In-Reply-To: <53666@nixpkgs.nixlore.dev>
References: <53666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53666#issuecomment-452594692
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zyedidia Thank you for the quick fix. No problems anymore.

@veprbl I updated the Literate package and also dub and dtools as they are connected to dmd. Everything should be good now.

@GrahamcOfBorg build dub dtools Literate
