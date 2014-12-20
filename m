From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dunst: doesn't read ~/.config/dunst/dunstrc
Date: Sat, 20 Dec 2014 23:19:41 +0000
Message-ID: <5222.c67753680@nixpkgs.nixlore.dev>
In-Reply-To: <5222@nixpkgs.nixlore.dev>
References: <5222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5222#issuecomment-67753680
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric: How do you feel about removing the `patchPhase` altogether?  Messages displayed by dunst wouldn't look as nice by default, but would be configurable, as specified by upstream.

If this works for you, I can file a PR and we can close this issue.
