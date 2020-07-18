From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Group packages by language/builder via dummy maintainer
Date: Sat, 18 Jul 2020 07:49:42 +0000
Message-ID: <89017.c660445378@nixpkgs.nixlore.dev>
In-Reply-To: <89017@nixpkgs.nixlore.dev>
References: <89017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89017#issuecomment-660445378
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting this in https://github.com/NixOS/nixpkgs/pull/93394 as `ofborg` doesn't seem to be able to handle maintainers that don't have github accounts.
