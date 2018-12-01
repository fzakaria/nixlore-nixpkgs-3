From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.4.12 -> 2.5.1
Date: Sat, 01 Dec 2018 00:09:06 +0000
Message-ID: <48438.c443377435@nixpkgs.nixlore.dev>
In-Reply-To: <48438@nixpkgs.nixlore.dev>
References: <48438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48438#issuecomment-443377435
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that in recent versions they've dropped the agent requirement for "system" apps, so we can potentially drop that whole annoyance and just go back to modifying the config file.
