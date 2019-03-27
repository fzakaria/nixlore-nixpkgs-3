From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Teradici PCoIP Client: init at 3.9.0~dev11
Date: Wed, 27 Mar 2019 23:19:02 +0000
Message-ID: <57312.c477383413@nixpkgs.nixlore.dev>
In-Reply-To: <57312@nixpkgs.nixlore.dev>
References: <57312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57312#issuecomment-477383413
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding point (1), @ttuegel explained that this `libQt5Declarative.so.5.6.3` is likely a proprietary shared library which can no longer be built from QT tarballs but which has apparently been built by some from this repo: https://github.com/qt/qtquick1/tree/5.6.2 — but that's not a Yak I'm prepared to shave now.

Still waiting for Teradici support to help with (2).
