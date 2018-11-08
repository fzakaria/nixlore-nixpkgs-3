From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase: qmake binary is not linked to ~/.nix-profile/bin/
Date: Thu, 08 Nov 2018 09:38:48 +0000
Message-ID: <49847.c436932503@nixpkgs.nixlore.dev>
In-Reply-To: <49847@nixpkgs.nixlore.dev>
References: <49847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49847#issuecomment-436932503
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try ```nix-shell -p qt5.qmake```
