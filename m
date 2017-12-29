From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: rewrite on top of GLib
Date: Fri, 29 Dec 2017 18:18:03 +0000
Message-ID: <33139.c354481469@nixpkgs.nixlore.dev>
In-Reply-To: <33139@nixpkgs.nixlore.dev>
References: <33139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33139#issuecomment-354481469
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`abort` is correct. Also, failed `unshare` might be a user configuration problem, or might be not, and coredump might be useful.
