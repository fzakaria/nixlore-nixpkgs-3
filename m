From: "krgn" <krgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added renoise
Date: Tue, 15 Sep 2015 21:39:16 +0000
Message-ID: <8402.c140554674@nixpkgs.nixlore.dev>
In-Reply-To: <8402@nixpkgs.nixlore.dev>
References: <8402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8402#issuecomment-140554674
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. Found another change needed to make `renoise` aware of jack; `libjack2` was missing from its dependencies.
