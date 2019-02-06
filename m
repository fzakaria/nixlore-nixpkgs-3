From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: API_ID_PUBLISHED_FLOOD at Telegram Desktop (api_id override?)
Date: Wed, 06 Feb 2019 21:38:23 +0000
Message-ID: <55271.c461197846@nixpkgs.nixlore.dev>
In-Reply-To: <55271@nixpkgs.nixlore.dev>
References: <55271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55271#issuecomment-461197846
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. https://my.telegram.org/apps states: "It is forbidden to pass this value to third parties." which would obviously be a requirement for us (to put it into `nixpkgs`).

I don't think they meant it that way. It would make all unofficial clients non-redistributable (it is guaranteed that the user can always fish out a key from a binary). We can't make keys to give out to third parties, but we should be able to make those for ourselves.
