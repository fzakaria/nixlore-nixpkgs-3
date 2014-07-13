From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybinder-3.0: Add package
Date: Sun, 13 Jul 2014 16:35:52 +0000
Message-ID: <2417.c48845337@nixpkgs.nixlore.dev>
In-Reply-To: <2417@nixpkgs.nixlore.dev>
References: <2417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2417#issuecomment-48845337
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan: Looks good.

Weird, keybinder3 lacks python and lua bindings (which keybinder has). Both packages seem to take the same buildInputs and documentation suggests keybinder3 also has python + lua bindings. Why this difference?
