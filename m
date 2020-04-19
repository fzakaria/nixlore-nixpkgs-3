From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferm: 2.4.1 -> 2.5
Date: Sun, 19 Apr 2020 22:59:41 +0000
Message-ID: <74841.c616239819@nixpkgs.nixlore.dev>
In-Reply-To: <74841@nixpkgs.nixlore.dev>
References: <74841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74841#issuecomment-616239819
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I agree with @c0bw3b's comment that `makeWrapper`should probably be in `nativeBuildInputs`, this wasn't introduced by this PR, so we're only improving things by merging it, not making anything worse. Merging as a consequence :)
