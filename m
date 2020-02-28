From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sentencepiece: split into multiple outputs, optional gperftools
Date: Fri, 28 Feb 2020 18:16:07 +0000
Message-ID: <81029.c592658344@nixpkgs.nixlore.dev>
In-Reply-To: <81029@nixpkgs.nixlore.dev>
References: <81029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81029#issuecomment-592658344
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in the Python derivation? Don't they result in the same derivation?

IIRC, no. different outputs will be exposed at different stages, so headers will be available during build, but not runtime.
