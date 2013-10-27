From: "mornfall" <mornfall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-4.8.1 build failure on stdenv-updates.
Date: Sun, 27 Oct 2013 14:38:38 +0000
Message-ID: <778.c27170303@nixpkgs.nixlore.dev>
In-Reply-To: <778@nixpkgs.nixlore.dev>
References: <778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/778#issuecomment-27170303
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is with isl referencing symbols not available in gcc's bootstrap libstdc++. I am test-building a fix...
