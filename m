From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime3: fix gksu support
Date: Sun, 16 Jun 2019 23:06:24 +0000
Message-ID: <63236.c502493355@nixpkgs.nixlore.dev>
In-Reply-To: <63236@nixpkgs.nixlore.dev>
References: <63236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63236#issuecomment-502493355
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not really like reintroducing `gksu` as it is abandoned and relies on GTK 2 and GConf. I would rather remove it from Sublime altogether, since it finally switched to GTK 3.

We should instead find out why did `pkexec` stop working.
