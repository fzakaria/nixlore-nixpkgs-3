From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service improvements
Date: Mon, 19 Jan 2015 15:56:20 +0000
Message-ID: <5846.c70516132@nixpkgs.nixlore.dev>
In-Reply-To: <5846@nixpkgs.nixlore.dev>
References: <5846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5846#issuecomment-70516132
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be a good idea to add `Use StartLimitBurst= to configure how many starts per interval are allowed`
not sure what's the default value of it.

or keep it to at least `5s` ..  
actually the same should be done in the dovecot commit https://github.com/NixOS/nixpkgs/pull/5845  where you changed it to `1s`
