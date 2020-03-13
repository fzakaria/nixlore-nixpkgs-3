From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond: fix broken meta.homepage
Date: Fri, 13 Mar 2020 15:58:24 +0000
Message-ID: <82497.c598793767@nixpkgs.nixlore.dev>
In-Reply-To: <82497@nixpkgs.nixlore.dev>
References: <82497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82497#issuecomment-598793767
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears this has been broken for some time, but has recently triggered ofBorg because previously dead code is no longer so, as of:
dd0de727fc20114e5dd7ddc5421d999ba8cdd9ee

CC @orivej @ryantm @grahamc
