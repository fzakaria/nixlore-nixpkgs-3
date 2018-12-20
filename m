From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdfmod module
Date: Thu, 20 Dec 2018 16:01:24 +0000
Message-ID: <52484.c449046905@nixpkgs.nixlore.dev>
In-Reply-To: <52484@nixpkgs.nixlore.dev>
References: <52484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52484#issuecomment-449046905
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mono 5.8 is the current default and that one still contains the magic number error on non-xterm terminals as mentioned above. Only mono versions >= 5.10, of which we package 5.14 as the latest stable release, contain that fix. I've changed the PR accordingly and excluded the dummy module again.
