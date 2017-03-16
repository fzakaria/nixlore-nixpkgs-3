From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: 4.3.1 -> 4.5.0
Date: Thu, 16 Mar 2017 22:07:26 +0000
Message-ID: <23943.c287205840@nixpkgs.nixlore.dev>
In-Reply-To: <23943@nixpkgs.nixlore.dev>
References: <23943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23943#issuecomment-287205840
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the unnecessary _preInstall_ action. The perl script `jeprof` runs fine anyway.
