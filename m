From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Disable parallel building
Date: Tue, 27 Nov 2018 01:09:53 +0000
Message-ID: <51082.c441859534@nixpkgs.nixlore.dev>
In-Reply-To: <51082@nixpkgs.nixlore.dev>
References: <51082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51082#issuecomment-441859534
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, I've tracked down the issue earlier today to a bug either in automake or how valgrind thinks automake works, and disabling parallel building should improve things in the meantime (from my limited understanding of the problem).
