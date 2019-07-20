From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dropPrivileges options for vault module
Date: Sat, 20 Jul 2019 12:29:35 +0000
Message-ID: <65089.c513463577@nixpkgs.nixlore.dev>
In-Reply-To: <65089@nixpkgs.nixlore.dev>
References: <65089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65089#issuecomment-513463577
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse  Thanks for the followup. It is not that i don't have other way to fix it ( i can override the unit definition to ran as root, add the `vault` user to the `keys` group so it can access the keys under /run/keys, ...) i just thought this would be the best way. Thanks again :)
