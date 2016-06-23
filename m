From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 18.3 -> 18.3.4
Date: Thu, 23 Jun 2016 02:22:37 +0000
Message-ID: <16244.c227932687@nixpkgs.nixlore.dev>
In-Reply-To: <16244@nixpkgs.nixlore.dev>
References: <16244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16244#issuecomment-227932687
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, one thing would be nice to change after all -- we try to avoid putting patches directly into Nixpkgs unless there's no stable URL for them at all. Try using `fetchpatch` and e.g. https://github.com/erlang/otp/pull/1023/commits/98b8650d22e94a5ff839170833f691294f6276d0.patch (append `.patch` to the commit link).

EDIT: fixed example: https://github.com/erlang/otp/commit/98b8650d22e94a5ff839170833f691294f6276d0.patch
