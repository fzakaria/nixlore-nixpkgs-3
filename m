From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: fix dynamic hash lookup
Date: Tue, 27 Sep 2016 19:32:51 +0000
Message-ID: <18915.c249973045@nixpkgs.nixlore.dev>
In-Reply-To: <18915@nixpkgs.nixlore.dev>
References: <18915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18915#issuecomment-249973045
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assumed that `cfg . attribute` is something different then `cfg.attribute`.
The thing, is my configuration broken after upgrade, an this was the only change.
