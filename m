From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libosmocore: 0.9.6 -> 0.12.1
Date: Sat, 08 Dec 2018 23:48:16 +0000
Message-ID: <51742.c445498702@nixpkgs.nixlore.dev>
In-Reply-To: <51742@nixpkgs.nixlore.dev>
References: <51742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51742#issuecomment-445498702
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is cleaned up now. I also moved all plugins from gnuradio that don't build on darwin into an `optionals isLinux` statement. The build failures on darwin and aarch64 are now due to other dependencies.
