From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: add version 4.2
Date: Mon, 23 May 2016 06:34:53 +0000
Message-ID: <15637.c220897877@nixpkgs.nixlore.dev>
In-Reply-To: <15637@nixpkgs.nixlore.dev>
References: <15637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15637#issuecomment-220897877
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please re-open against `staging`, this PR will cause _everything_ to rebuild. Changes like this are typically kept out of `master` to avoid disruption while the build farm catches up. Alternatively, only add gnumake42 without making it the default gnumake.
