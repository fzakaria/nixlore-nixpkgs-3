From: "amckague" <amckague@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel can't find ar
Date: Thu, 26 Jul 2018 13:35:52 +0000
Message-ID: <38471.c408099591@nixpkgs.nixlore.dev>
In-Reply-To: <38471@nixpkgs.nixlore.dev>
References: <38471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38471#issuecomment-408099591
X-GitHub-Login: amckague
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like patching scripts that generate scripts helps https://github.com/amckague/nixpkgs/commit/0326835055a5b4e2d2a1074e51e32b0d58136783#diff-4746b81564a01e241a84d455575437e7R89 I'm new to making this kind of change so any suggestions are welcome. @abbradar ?
