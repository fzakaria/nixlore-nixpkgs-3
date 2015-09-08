From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Tue, 08 Sep 2015 16:13:16 +0000
Message-ID: <287.c138616470@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-138616470
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh! For `xetex` we need wrapper to pass `argv[0]` for `xelatex` to work properly!
