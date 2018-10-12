From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: evil-collection not working
Date: Fri, 12 Oct 2018 19:01:09 +0000
Message-ID: <47993.c429427788@nixpkgs.nixlore.dev>
In-Reply-To: <47993@nixpkgs.nixlore.dev>
References: <47993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47993#issuecomment-429427788
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the var is ```evil-want-integration``` not ```evil-wants-integration```. Does that help at all?

https://github.com/emacs-evil/evil-collection/blob/abc9dd60f71ccc1f24803a12d853f84b4a8b258c/evil-collection.el#L40
