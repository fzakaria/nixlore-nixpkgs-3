From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installer iso does not boot with AMD Ryzen 7 with Vega 10 integrated graphics
Date: Mon, 21 Jan 2019 02:24:40 +0000
Message-ID: <54378.c455929350@nixpkgs.nixlore.dev>
In-Reply-To: <54378@nixpkgs.nixlore.dev>
References: <54378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54378#issuecomment-455929350
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this updated configuration https://gist.github.com/abe5657d930ec47e9a7a9817eb989679                                                                                                                                                           
but still no change in the problem.

@symphorien suggested the boot.crashDump.enable, but it seems like it isn't getting far enough to generate any kind of crash dump.
