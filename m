From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sentencepiece: split into multiple outputs, optional gperftools
Date: Wed, 26 Feb 2020 11:38:59 +0000
Message-ID: <81029.c591383096@nixpkgs.nixlore.dev>
In-Reply-To: <81029@nixpkgs.nixlore.dev>
References: <81029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81029#issuecomment-591383096
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not explicitly select the output you want in `buildInputs`?
