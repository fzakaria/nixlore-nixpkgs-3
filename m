From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update: meguca, quicktemplate, statik, hydron -> Convert to buildGoModule
Date: Thu, 29 Aug 2019 03:44:42 +0000
Message-ID: <67666.c526008532@nixpkgs.nixlore.dev>
In-Reply-To: <67666@nixpkgs.nixlore.dev>
References: <67666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67666#issuecomment-526008532
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>sslCertificate and postgresArgs options disappear, is that ok ? why ? anyway to achieve the same behavior otherwise

Yes, meguca doesn't support SSL in postgres, and postgresArgs is deprecated by the new config file, and is impossible to use command arguments now.
