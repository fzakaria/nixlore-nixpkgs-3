From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: fix incorrect sha256
Date: Sat, 24 Mar 2018 12:51:18 +0000
Message-ID: <37728.c375887151@nixpkgs.nixlore.dev>
In-Reply-To: <37728@nixpkgs.nixlore.dev>
References: <37728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37728#issuecomment-375887151
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, it segfaults when I start it, though that's most likely unrelated to this PR &ndash; it seems like something around Qt plugin impurities.
