From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GOROOT missing bin/go
Date: Tue, 10 Jan 2017 02:05:01 +0000
Message-ID: <16387.c271465867@nixpkgs.nixlore.dev>
In-Reply-To: <16387@nixpkgs.nixlore.dev>
References: <16387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16387#issuecomment-271465867
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR for this was closed. GOROOT=${pkgs.go}/share/go, $GOROOT/bin/go now works for go 1.7
