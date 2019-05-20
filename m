From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: 3.9 -> 3.11
Date: Mon, 20 May 2019 17:02:44 +0000
Message-ID: <61745.c494070835@nixpkgs.nixlore.dev>
In-Reply-To: <61745@nixpkgs.nixlore.dev>
References: <61745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61745#issuecomment-494070835
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, @abbradar -- perhaps we should go ahead and take the time to make this multi output? Based on `criu-3.9` it looks like we could at least have `["out" "man" "lib" "dev"]`.

(Ideally the python `libcrui` package should be split out too but that's a whole separate can of worms, probably.)

Either way this isn't a blocker, just a suggestion.
