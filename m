From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: 45.1.1 -> 45.2.0
Date: Fri, 08 Jul 2016 15:02:44 +0000
Message-ID: <16659.c231383644@nixpkgs.nixlore.dev>
In-Reply-To: <16659@nixpkgs.nixlore.dev>
References: <16659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16659#issuecomment-231383644
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0: Ah, it's not sha256 vs sha512 error, but just a wrong attribute reference in thunderbird-bin/default. I guess someone skipped an important commit when backporting thunderbird to stable...
