From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Concatenate types.listOf types.string to string
Date: Wed, 11 Jul 2018 17:23:45 +0000
Message-ID: <43362.c404247958@nixpkgs.nixlore.dev>
In-Reply-To: <43362@nixpkgs.nixlore.dev>
References: <43362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43362#issuecomment-404247958
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! That did it!
`concatStringsSep` works!
