From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] notmuch: set emacs off by default
Date: Tue, 07 Apr 2020 14:24:48 +0000
Message-ID: <84610.c610417532@nixpkgs.nixlore.dev>
In-Reply-To: <84610@nixpkgs.nixlore.dev>
References: <84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84610#issuecomment-610417532
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible instead to add a `lib` output to notmuch? In theory (I haven't tried) it should remove Emacs from the runtime closure for consumers that only use the library component itself.
