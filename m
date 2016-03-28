From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox service: fix use of deprecated option names
Date: Mon, 28 Mar 2016 02:54:45 +0000
Message-ID: <14176.c202207767@nixpkgs.nixlore.dev>
In-Reply-To: <14176@nixpkgs.nixlore.dev>
References: <14176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14176#issuecomment-202207767
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is actually a bugfix. The old deprecated module in addition to raising a warning also tries to set the correct variable, which turns out to be wrong.
