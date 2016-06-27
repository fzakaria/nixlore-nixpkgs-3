From: "meiersi-da" <meiersi-da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsevents node module segfaults on OS X
Date: Mon, 27 Jun 2016 13:57:02 +0000
Message-ID: <15765.c228752815@nixpkgs.nixlore.dev>
In-Reply-To: <15765@nixpkgs.nixlore.dev>
References: <15765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15765#issuecomment-228752815
X-GitHub-Login: meiersi-da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very likely related to #12346. I'm also tracking down a similar issue with the Python `watchdog` application. It is being linked against both the system and the nixpkgs version of CoreFoundation.
