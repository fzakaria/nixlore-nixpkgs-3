From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imag: init at 0.10.1
Date: Thu, 28 May 2020 08:08:23 +0000
Message-ID: <89016.c635187059@nixpkgs.nixlore.dev>
In-Reply-To: <89016@nixpkgs.nixlore.dev>
References: <89016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89016#issuecomment-635187059
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@filalex77 Isn't `passthru.tests` usually for nixos modules tests?

I can see the tests in the linux build log, so I thought it was the BSD-style `script` that captured the output? Another point that bugs me is that I don't know if the `script` in the darwin build returns the same error code as the command it runs, so it's possible we might not see the darwin tests fail :-/
