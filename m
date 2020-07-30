From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Thu, 30 Jul 2020 09:35:05 +0000
Message-ID: <84232.c666260412@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-666260412
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reinhardt @marcus7070 Apparently `pyqtwebengine` (and `qutebrowser`) is also broken on master: #92500 :scream: 

I think we should merge this PR now, and then get `pyqtwebengine` working after that.  I'm tired of building qt locally.  We probably also need to revert #92500, because I don't expect the 5.15 version of `pyqtwebengine` to work with 5.14.
