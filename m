From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: init at 9.11.0
Date: Sun, 11 Sep 2016 12:42:35 +0000
Message-ID: <18507.c246178307@nixpkgs.nixlore.dev>
In-Reply-To: <18507@nixpkgs.nixlore.dev>
References: <18507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18507#issuecomment-246178307
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch @rasendubi !  I removed that one.  I saw that other builds are also failing, e.g. the MacOS build fails with a missing `g++` error.  Should I chose something different for supported platforms?
