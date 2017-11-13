From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use case for wine64 vs winewow?
Date: Mon, 13 Nov 2017 09:32:29 +0000
Message-ID: <21913.c343862022@nixpkgs.nixlore.dev>
In-Reply-To: <21913@nixpkgs.nixlore.dev>
References: <21913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21913#issuecomment-343862022
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WineWOW needs the wine64 binary.

I commented this a bit in a hurry. While the statement is not wrong, it's not a good reason for `wine64` being called exactly that, or even for it to be in `all-packages.nix`.
To be quite honest, I'm not quite happy with wine configuration in nix either, but if we were to change the naming, it should be done once, coherently and the current method should be deprecated, not removed. I'll open a separate ticket for that.
