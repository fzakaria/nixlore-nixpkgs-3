From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs manual has an insane number of dependencies
Date: Wed, 19 Jun 2019 10:30:07 +0000
Message-ID: <63513.c503503825@nixpkgs.nixlore.dev>
In-Reply-To: <63513@nixpkgs.nixlore.dev>
References: <63513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63513#issuecomment-503503825
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixdoc` we probably want to keep, since it keeps the function documentation up to date. The `pandoc` portion could probably be dropped by porting the existing `.md` to `.xml`, and adding "how to write markdown, and convert it to XML" to the docs.
