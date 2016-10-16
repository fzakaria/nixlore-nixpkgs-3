From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: no separate output for tkinter but build interpreter twice
Date: Sun, 16 Oct 2016 21:42:59 +0000
Message-ID: <19594.c254077234@nixpkgs.nixlore.dev>
In-Reply-To: <19594@nixpkgs.nixlore.dev>
References: <19594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19594#issuecomment-254077234
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh just to make sure I understand this properly, the old `pythonFull` boils down to `python.withPackages (p: [ p.tkinter ])` after this, right?
