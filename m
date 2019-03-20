From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS silently doesn't generate Device sections if videoDriver is not recognized
Date: Wed, 20 Mar 2019 23:17:07 +0000
Message-ID: <28235.c475064964@nixpkgs.nixlore.dev>
In-Reply-To: <28235@nixpkgs.nixlore.dev>
References: <28235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28235#issuecomment-475064964
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't we fix this with a `types.enum` ?
