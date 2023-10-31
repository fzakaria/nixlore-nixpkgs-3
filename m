From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qtile missing optional python modules
Date: Tue, 31 Oct 2023 11:00:22 +0000
Message-ID: <45039.c1786986042@nixpkgs.nixlore.dev>
In-Reply-To: <45039@nixpkgs.nixlore.dev>
References: <45039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45039#issuecomment-1786986042
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What part of Qtile needs `pythonwifi`? I can see in the docs that the ImapWidget needs `keyring`, but I can't find anything about `pythonwifi`, and the WlanWidget works just fine without it.
