From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: 2.19.2 -> 2.20.1
Date: Sat, 29 Dec 2018 19:48:27 +0000
Message-ID: <52575.c450515695@nixpkgs.nixlore.dev>
In-Reply-To: <52575@nixpkgs.nixlore.dev>
References: <52575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52575#issuecomment-450515695
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One fix that I have thought of is to modify the gettext patch so that it points to '${gettext}' when not in test environment, but leave the script to search from $PATH when it is in test environment.
