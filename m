From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopt.cpp: init at 0.6.2
Date: Mon, 27 Mar 2017 10:47:30 +0000
Message-ID: <23400.c289418541@nixpkgs.nixlore.dev>
In-Reply-To: <23400@nixpkgs.nixlore.dev>
References: <23400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23400#issuecomment-289418541
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm: I forced an LD_LIBRARY_PATH during the checkPhase, so the unit test binaries can properly find the library. What's your opinion on the native v. non-native issue?
