From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balsa: 2.5.7 -> 2.5.9
Date: Tue, 26 Nov 2019 18:11:41 +0000
Message-ID: <74118.c558753148@nixpkgs.nixlore.dev>
In-Reply-To: <74118@nixpkgs.nixlore.dev>
References: <74118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74118#issuecomment-558753148
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After removing `~/.balsa` the program `balsa-ab` gives segmentation fault (core dumped) for me too.

Tested on archlinux too, with the same behaviour.
