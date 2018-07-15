From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf/setup-hook.sh removes runtimeDependencies added by autoPatchelfHook
Date: Sun, 15 Jul 2018 19:16:07 +0000
Message-ID: <43082.c405111724@nixpkgs.nixlore.dev>
In-Reply-To: <43082@nixpkgs.nixlore.dev>
References: <43082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43082#issuecomment-405111724
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't `patchelf --shrink-rpath` keep the rpath entry as long as there's a DT_NEEDED entry for that dynamic library?
