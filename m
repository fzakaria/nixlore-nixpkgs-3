From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] setup.sh: add dontConfigure
Date: Mon, 01 Jul 2019 08:11:34 +0000
Message-ID: <63520.r256188262@nixpkgs.nixlore.dev>
In-Reply-To: <63520@nixpkgs.nixlore.dev>
References: <63520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63520#pullrequestreview-256188262
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I prefer theses options over overriding phases. It is easier to read and documented over what `unpackPhase = ":";` does. To people not so familiar with shell, it might be not clear what `:` does.

Reviewed-by: Mic92 <Mic92@users.noreply.github.com>
