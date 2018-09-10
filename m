From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parallel: cleanup
Date: Mon, 10 Sep 2018 20:00:34 +0000
Message-ID: <46476.c420040889@nixpkgs.nixlore.dev>
In-Reply-To: <46476@nixpkgs.nixlore.dev>
References: <46476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46476#issuecomment-420040889
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the file is wrapped, patchShebangs misses the file `.parallel-wrapped' because it's hidden (I think)?

Not sure when will get back to this, sorry, but when I do I can try strictDeps as you suggest! :)
