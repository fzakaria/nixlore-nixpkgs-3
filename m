From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to prevent a requireFile derivation from being garbage-collected?
Date: Tue, 24 Oct 2017 20:10:55 +0000
Message-ID: <30609.c339116040@nixpkgs.nixlore.dev>
In-Reply-To: <30609@nixpkgs.nixlore.dev>
References: <30609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30609#issuecomment-339116040
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like "keepSource ? config.requireFile.keepSource or false"? (I like it!)
