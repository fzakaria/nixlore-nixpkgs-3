From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc-wrapper: Correctly handle response files.
Date: Mon, 18 Aug 2014 10:08:11 +0000
Message-ID: <3654.c52473322@nixpkgs.nixlore.dev>
In-Reply-To: <3654@nixpkgs.nixlore.dev>
References: <3654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3654#issuecomment-52473322
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I didn't bother to rewrite patches for all those wrappers yet, especially because it might not only break argument handling but a lot more. And this PR is not only for the `ld` wrapper but for anything that we wrap which handles `@response_file`, `gcc` itself included.
