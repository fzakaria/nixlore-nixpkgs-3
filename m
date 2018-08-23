From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam's "Steam Play" feature does not work on NixOS
Date: Thu, 23 Aug 2018 00:54:54 +0000
Message-ID: <45492.c415236196@nixpkgs.nixlore.dev>
In-Reply-To: <45492@nixpkgs.nixlore.dev>
References: <45492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45492#issuecomment-415236196
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to this [document](https://github.com/zfigura/wine/blob/esync/README.esync), "esync creates one eventfd descriptor for each synchronization object". Honestly, I don't fully understand what a "synchronization object" is but it appears that some games require more synchronization objects. The game I tested was Quake Live.
