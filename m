From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwin_x11 crashes when switching virtual desktop
Date: Tue, 30 Mar 2021 00:54:41 +0000
Message-ID: <60312.c809823359@nixpkgs.nixlore.dev>
In-Reply-To: <60312@nixpkgs.nixlore.dev>
References: <60312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60312#issuecomment-809823359
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar issue just now where kwin crashed when using Alt+Tab (the Task Switcher), but only when using certain Task Switcher visualizations. Deleting all `.qmlc` and `.jsc` files in `~/.cache` fixed the problem for me.
