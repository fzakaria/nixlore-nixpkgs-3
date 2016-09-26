From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow boot after "openssl: 1.0.1t -> 1.0.1u, 1.0.2h -> 1.0.2i, 1.1.0 -> 1.1.0a"
Date: Mon, 26 Sep 2016 09:09:48 +0000
Message-ID: <18939.c249518167@nixpkgs.nixlore.dev>
In-Reply-To: <18939@nixpkgs.nixlore.dev>
References: <18939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18939#issuecomment-249518167
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird problem indeed... I would try some "bisection" of this by manually editing the grub config and trying out a couple of combinations like (old kernel, new initrd, new systemConfig), (new kernel, old initrd, old systemConfig) and so on.
