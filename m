From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GnuTLS: 3.4.11 -> 3.4.13 / GnuTLS35: init -> 3.5.1
Date: Mon, 20 Jun 2016 21:49:32 +0000
Message-ID: <16360.c227280463@nixpkgs.nixlore.dev>
In-Reply-To: <16360@nixpkgs.nixlore.dev>
References: <16360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16360#issuecomment-227280463
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After building on NixOS, I noticed some impurity: one of the (new) tests required needed a shell, which was added and squashed into the commit.
