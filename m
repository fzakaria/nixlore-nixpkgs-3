From: "pesterhazy" <pesterhazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: 1.5 darwin
Date: Sat, 12 Sep 2015 15:08:51 +0000
Message-ID: <9558.c139783131@nixpkgs.nixlore.dev>
In-Reply-To: <9558@nixpkgs.nixlore.dev>
References: <9558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9558#issuecomment-139783131
X-GitHub-Login: pesterhazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to investigate, but current `master` doesn't work on OSX anymore because of `find` params. The issue appears to be fixed in `staging` but on my lowly macbook air it takes too long to rebuild everything.
