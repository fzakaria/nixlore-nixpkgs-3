From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.20.1 -> 3.21.0
Date: Mon, 30 Oct 2017 22:38:33 +0000
Message-ID: <30927.c340605939@nixpkgs.nixlore.dev>
In-Reply-To: <30927@nixpkgs.nixlore.dev>
References: <30927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30927#issuecomment-340605939
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`perl-DBD-SQLite-1.50` fails some tests, so it won't get to building `nixStable`, but `nixUnstable` builds OK.
