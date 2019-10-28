From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura: cannot open links
Date: Mon, 28 Oct 2019 16:29:37 +0000
Message-ID: <71249.c547030281@nixpkgs.nixlore.dev>
In-Reply-To: <71249@nixpkgs.nixlore.dev>
References: <71249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71249#issuecomment-547030281
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rnhmjoj I think I know why, do you have [...] in your zathurarc?

No, sorry, I do not.

I've just built a NixOS VM and run zathura (so default config) in it: still works as expected.
If I were you I'd try to reproduce the bug by either stripping down your setup or by builting it gradually in a VM.
