From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopt.cpp: init at 0.6.2
Date: Sat, 04 Mar 2017 15:32:02 +0000
Message-ID: <23400.c284158580@nixpkgs.nixlore.dev>
In-Reply-To: <23400@nixpkgs.nixlore.dev>
References: <23400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23400#issuecomment-284158580
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz: I'm new to cross compiling and confused. When the library is built, it is built in a way that it can be run on some target system. Why do we need the test-dependencies built for the host system? Can the build host even run the cross-compiled tests?
