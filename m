From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update lilypond*
Date: Tue, 11 Jun 2019 13:37:37 +0000
Message-ID: <62937.c500844809@nixpkgs.nixlore.dev>
In-Reply-To: <62937@nixpkgs.nixlore.dev>
References: <62937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62937#issuecomment-500844809
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>```nix
>self: super {
>  lilypond-with-improviso = super.lilypond-with-fonts [ improviso ];
>}
>```

This is probably impossible as `improviso` has to be imported from its scope…
