From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20190401_a -> 20190501_a
Date: Thu, 23 May 2019 10:34:34 +0000
Message-ID: <61895.c495164627@nixpkgs.nixlore.dev>
In-Reply-To: <61895@nixpkgs.nixlore.dev>
References: <61895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61895#issuecomment-495164627
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds fine on Darwin now, ~but binaries segfault because pango does not have X11 enabled by default~. This is fixed by #61942 .
