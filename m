From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf/setup-hook.sh removes runtimeDependencies added by autoPatchelfHook
Date: Sun, 15 Jul 2018 18:10:56 +0000
Message-ID: <43082.c405108014@nixpkgs.nixlore.dev>
In-Reply-To: <43082@nixpkgs.nixlore.dev>
References: <43082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43082#issuecomment-405108014
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OTOH, forget that, that's too complicated, we just need to make sure the `autoPatchelfHook` runs after `patchelf`.
