From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can I replace systemd with OpenRC or runit on NixOS?
Date: Sun, 26 Mar 2017 12:46:23 +0000
Message-ID: <24346.c289280920@nixpkgs.nixlore.dev>
In-Reply-To: <24346@nixpkgs.nixlore.dev>
References: <24346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24346#issuecomment-289280920
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we'd want to *replace* systemd, only abstract our services to a level where we can switch init systems quite easily.
