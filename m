From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse service: Make url_preview_enabled optional
Date: Fri, 25 Nov 2016 04:47:49 +0000
Message-ID: <20609.c262880223@nixpkgs.nixlore.dev>
In-Reply-To: <20609@nixpkgs.nixlore.dev>
References: <20609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20609#issuecomment-262880223
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqyiel The defaults are defined [in the source](https://github.com/matrix-org/synapse/blob/master/synapse/config/repository.py#L165).

edit: Er, nevermind, I see that's what you linked to already. I'd think defaulting to the suggested options would be safest, since we can update that default in the face of errors while an individual admin might not, but I don't feel strongly about it.
