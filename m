From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man pages no longer available
Date: Wed, 19 Dec 2018 13:48:31 +0000
Message-ID: <15392.c448602417@nixpkgs.nixlore.dev>
In-Reply-To: <15392@nixpkgs.nixlore.dev>
References: <15392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15392#issuecomment-448602417
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing section 3 strikes me as a bug for a standard Linux operating system. Feel free to strip it out of embedded devices, of course. But when lots of utility pages refer to lib pages, it's a poor experience to have them mysteriously missing. (e.g. getopt(1) referring to getopt(3))
