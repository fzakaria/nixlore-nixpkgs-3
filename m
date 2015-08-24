From: "CestDiego" <CestDiego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix scrolling with UTF-8 characters in Conky
Date: Mon, 24 Aug 2015 04:03:53 +0000
Message-ID: <9417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9417
X-GitHub-Login: CestDiego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using Conky with [spotify-control](https://github.com/mgarratt/spotify-control) and when
having songs with special characters (which happened to me more often
than not) the whole UI broke down. Then I realized it was a known bug,
but it has a [fix](https://wiki.archlinux.org/index.php/Conky#Fix_scrolling_with_UTF-8_multibyte_characters).

This is my  first contribution and it's not really a lot of code. But
I'm open to change this to an optional value if you think it should be
like that. (because in arch linux it is another `package`)

I think this is an important thing to fix, though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9417
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
