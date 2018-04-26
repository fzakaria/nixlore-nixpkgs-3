From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.4 -> 7.2.5
Date: Thu, 26 Apr 2018 21:02:37 +0000
Message-ID: <39528.c384787995@nixpkgs.nixlore.dev>
In-Reply-To: <39528@nixpkgs.nixlore.dev>
References: <39528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39528#issuecomment-384787995
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, hhvm seems to not build. But from my testing I can confirm that it didn't build without the PHP update anyway. So this PR doesn't change anything regarding hhvm.

Therefore I say, this PR looks good to me. But needs backporting to 18.03. I hope someone with commit access comes around to do this :+1:
