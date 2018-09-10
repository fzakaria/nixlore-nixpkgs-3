From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Mon, 10 Sep 2018 12:05:40 +0000
Message-ID: <38991.c419889357@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-419889357
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That still requires me to make a modified derivation for each program I care about though, unless I'm misunderstanding something - I can't just substitute the glibc derivation system-wide.
