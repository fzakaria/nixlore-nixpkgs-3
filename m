From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Wed, 01 Jan 2014 20:36:58 +0000
Message-ID: <1187.c31429713@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-31429713
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changed the code to always pax mark executables, as suggested.
- Now we also explicitly set all flags with paxctl.
- Changed paxctl to be a native build input, rather than a regular build input.
- Added pax markings for llvm, gcc, oraclejdk7, spidermonkey and gstreamer.
