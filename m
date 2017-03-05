From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: enable darwin build
Date: Sun, 05 Mar 2017 18:24:50 +0000
Message-ID: <23393.c284249143@nixpkgs.nixlore.dev>
In-Reply-To: <23393@nixpkgs.nixlore.dev>
References: <23393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23393#issuecomment-284249143
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait a minute, i see that we get the xnu stuff:
https://opensource.apple.com/source/xnu/xnu-1456.1.26/osfmk/mach/

How can we put this to buildInputs?
