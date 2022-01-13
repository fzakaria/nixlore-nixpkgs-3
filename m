From: "baracunatana" <baracunatana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell dictionary
Date: Thu, 13 Jan 2022 21:41:50 +0000
Message-ID: <1000.c1012538131@nixpkgs.nixlore.dev>
In-Reply-To: <1000@nixpkgs.nixlore.dev>
References: <1000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1000#issuecomment-1012538131
X-GitHub-Login: baracunatana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If, like me, you had problems using aspell from emacs after upgrading to NixOS 21.11, what worked for me was adding `data-dir /run/current-system/sw/lib/aspell` to `~/.aspell.conf`
