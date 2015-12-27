From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: major refactor
Date: Sun, 27 Dec 2015 15:40:35 +0000
Message-ID: <11977.c167420932@nixpkgs.nixlore.dev>
In-Reply-To: <11977@nixpkgs.nixlore.dev>
References: <11977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11977#issuecomment-167420932
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe additional cleanups could be done. In particular, maybe the large `matplotlib` dependency is not actually needed since Anki since version 2 displays the statistics using an embedded HTML page with various jquery libraries. The `matplotlib` dependency is only in the `oldanki` library which I _think_ is only used for migrating old Anki decks.
