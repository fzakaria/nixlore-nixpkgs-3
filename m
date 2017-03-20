From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dwarf-fortress won't start
Date: Mon, 20 Mar 2017 14:10:31 +0000
Message-ID: <24104.c287770103@nixpkgs.nixlore.dev>
In-Reply-To: <24104@nixpkgs.nixlore.dev>
References: <24104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24104#issuecomment-287770103
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this on unstable using your commit. The line says: `mkdir -p "$DF_DIR/$(dirname "$path")"`, there is no sign of `./result/bin`. Can you show me your version of this file? Maybe there is some kind of nondeterminism involved...
