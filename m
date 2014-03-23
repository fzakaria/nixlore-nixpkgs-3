From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] icedtea7, icedtea7_web: New packages
Date: Sun, 23 Mar 2014 20:59:15 +0000
Message-ID: <2018.c38397065@nixpkgs.nixlore.dev>
In-Reply-To: <2018@nixpkgs.nixlore.dev>
References: <2018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2018#issuecomment-38397065
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I have done some minimal testing, namely compiling a Hello World program and starting a Java GUI application, and I haven't noticed any problems.

Also, the NixOS tests which depend on openjdk/openjre do pass if I switch openjdk/openjre to be equal to icedtea7_jdk/icedtea7_jre :)
