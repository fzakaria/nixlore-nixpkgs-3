From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Sat, 16 Mar 2019 22:14:15 +0000
Message-ID: <57027.c473597005@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-473597005
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ad `dconf`, perhaps “[some flavors of Unix](https://docs.python.org/3.7/library/os.html#os.pipe2)” does not include Darwin. I would not call it a blocker since we eliminated `dconf` from most Mac packages.
