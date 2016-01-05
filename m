From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/meta.xml: don't encourage users to add a meta.version attribute
Date: Tue, 05 Jan 2016 18:40:59 +0000
Message-ID: <12156.c169092664@nixpkgs.nixlore.dev>
In-Reply-To: <12156@nixpkgs.nixlore.dev>
References: <12156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12156#issuecomment-169092664
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're currently extracting version from `name`, having a separate attribute for version would eliminate this error prone approach. No code or docs yet, this is just my suggestion for Nix.
