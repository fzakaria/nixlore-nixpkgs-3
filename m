From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtkeychain: add libsecret support
Date: Sat, 27 Apr 2019 19:58:54 +0000
Message-ID: <60327.c487315287@nixpkgs.nixlore.dev>
In-Reply-To: <60327@nixpkgs.nixlore.dev>
References: <60327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60327#issuecomment-487315287
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I tried without it and it did not work. Not sure why they are linking. (Edit: they seem to use types from the library, though I am not sure why would that require linking.)

Keeping the `LD_LIBRARY_PATH` saves the token to keyring.
