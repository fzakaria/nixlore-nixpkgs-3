From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: remove $out/bin/__pycache__ in fixup phase
Date: Sun, 29 Oct 2017 03:44:45 +0000
Message-ID: <30915.c340235498@nixpkgs.nixlore.dev>
In-Reply-To: <30915@nixpkgs.nixlore.dev>
References: <30915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30915#issuecomment-340235498
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These files could be avoided in the first place by creating an environment variable called `$PYTHONDONTWRITEBYTECODE`.

Maybe this is a better fix?
