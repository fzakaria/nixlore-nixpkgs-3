From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox enable content sandbox
Date: Thu, 13 Aug 2020 03:42:18 +0000
Message-ID: <50428.c673234703@nixpkgs.nixlore.dev>
In-Reply-To: <50428@nixpkgs.nixlore.dev>
References: <50428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50428#issuecomment-673234703
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That comment can be removed. From some investigating into [old-configure.in](https://github.com/mozilla/gecko-dev/blob/master/old-configure.in) that configure flag is seemingly gone. Also `Content Process Sandboxing` reports `true` in `about:support` which makes me believe that it has been folded into the default enabled sandbox.
