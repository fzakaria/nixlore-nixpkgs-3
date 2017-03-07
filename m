From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msmtp: 1.6.4 -> 1.6.6 and make it nix friendly
Date: Tue, 07 Mar 2017 00:07:18 +0000
Message-ID: <23265.c284576754@nixpkgs.nixlore.dev>
In-Reply-To: <23265@nixpkgs.nixlore.dev>
References: <23265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23265#issuecomment-284576754
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That explains it @grahamc, thanks. But the real issue is that libbsd doesn't build on darwin. Any ideas how to troubleshoot that without access to a mac?
