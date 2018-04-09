From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clementine: provide free derivation by default
Date: Mon, 09 Apr 2018 17:27:24 +0000
Message-ID: <38513.c379830097@nixpkgs.nixlore.dev>
In-Reply-To: <38513@nixpkgs.nixlore.dev>
References: <38513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38513#issuecomment-379830097
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previously we used `clementine` and `clementineFree` as toplevel attributes, I didn't introduce a new one. In order to remain consistent I justed swapped both attributes and renamed `clementineFree` accordingly to `clementineUnfree`.
