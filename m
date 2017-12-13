From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telepathy-morse: init at 0.1.0
Date: Wed, 13 Dec 2017 04:04:11 +0000
Message-ID: <32622.c351276004@nixpkgs.nixlore.dev>
In-Reply-To: <32622@nixpkgs.nixlore.dev>
References: <32622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32622#issuecomment-351276004
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the git version, it no longer fails on weird error. Now, the problem is, empathy does not provide any dialogue for entering the authentication code. Maybe polari intercepted the dbus call or something.

Also I am now blocked by the Telegram server for trying to authenticate too often. You can run `$(nix-build -A telepathy_morse)/libexec/telepathy-morse` if you want to try it. Empathy is on master.
