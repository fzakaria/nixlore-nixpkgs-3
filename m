From: "uskudnik" <uskudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsung: Add package tsung version 1.7.0
Date: Sun, 16 Sep 2018 21:45:10 +0000
Message-ID: <46577.c421838867@nixpkgs.nixlore.dev>
In-Reply-To: <46577@nixpkgs.nixlore.dev>
References: <46577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46577#issuecomment-421838867
X-GitHub-Login: uskudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb I've made it use python2 and included matplotlib which is required for it to work. I've also exposed `tsung_stats.pl` since it's also something that is frequently used.
