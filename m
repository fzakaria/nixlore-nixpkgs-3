From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-iconv does not build using a custom store location
Date: Wed, 09 Oct 2019 16:24:13 +0000
Message-ID: <70856.c540077991@nixpkgs.nixlore.dev>
In-Reply-To: <70856@nixpkgs.nixlore.dev>
References: <70856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70856#issuecomment-540077991
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird! glibcIconv is using runCommand so it shouldn't require unpacking a source. There may be some issue involving a custom Nix store path here.
