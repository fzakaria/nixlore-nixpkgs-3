From: "marzipankaiser" <marzipankaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ricty broken because mirror 403s
Date: Sun, 20 Oct 2019 12:01:19 +0000
Message-ID: <71436.c544245919@nixpkgs.nixlore.dev>
In-Reply-To: <71436@nixpkgs.nixlore.dev>
References: <71436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71436#issuecomment-544245919
X-GitHub-Login: marzipankaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible hotfix: Use `http://www.yusa.lab.uec.ac.jp/\~yusa/ricty/ricty_generator.sh` as url which provides the needed source, but sadly no https, and this is not a mirror with versions in the url.
