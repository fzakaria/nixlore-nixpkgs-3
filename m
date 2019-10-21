From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainloop-community: 1.12.1 -> 1.13.0
Date: Mon, 21 Oct 2019 23:32:10 +0000
Message-ID: <67131.c544750882@nixpkgs.nixlore.dev>
In-Reply-To: <67131@nixpkgs.nixlore.dev>
References: <67131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67131#issuecomment-544750882
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ Unfortunately, I don't have a good idea for how to do this. If you used `fetchurl` twice in the file, then it would know to stay away from it. I guess it should also stay away from files that mention `sha256` more than once!
