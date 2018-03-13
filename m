From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Tue, 13 Mar 2018 05:51:03 +0000
Message-ID: <36842.c372554723@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-372554723
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `check-all-executables` functions might even have a check mode that is even more general and check for special return codes that indicate a fatal error (126-165, http://www.tldp.org/LDP/abs/html/exitcodes.html). The motivation behind that is the fact, that once in while I have come across packages that build but crash with a segfault or a linker error.
