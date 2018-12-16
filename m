From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geany: 1.33 -> 1.34
Date: Sun, 16 Dec 2018 19:13:09 +0000
Message-ID: <52356.c447668044@nixpkgs.nixlore.dev>
In-Reply-To: <52356@nixpkgs.nixlore.dev>
References: <52356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52356#issuecomment-447668044
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected down to b9d77e9f518cb2986c093ee53250ec284d855c8a

@jtojnar did you see other applications segfault due to gdk_pixbuf update?
