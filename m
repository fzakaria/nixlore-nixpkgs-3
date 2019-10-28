From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Po4a: fix build
Date: Mon, 28 Oct 2019 14:51:39 +0000
Message-ID: <72170.c546982836@nixpkgs.nixlore.dev>
In-Reply-To: <72170@nixpkgs.nixlore.dev>
References: <72170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72170#issuecomment-546982836
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't figure out what changed with Term::ReadKey or our Perl env that cause Po4a build to get stuck... But without this optional dep the build goes fine.
