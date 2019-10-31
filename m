From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AccountsService in NixOS ignores vendor extensions
Date: Thu, 31 Oct 2019 23:56:29 +0000
Message-ID: <72396.c548614598@nixpkgs.nixlore.dev>
In-Reply-To: <72396@nixpkgs.nixlore.dev>
References: <72396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72396#issuecomment-548614598
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would just drop the checks. The assumptions might not make sense even with FHS systems, since AccountsService uses XDG_DATA_DIRS to find the extensions.
