From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: 45.1.1 -> 45.2.0
Date: Fri, 08 Jul 2016 14:41:26 +0000
Message-ID: <16659.c231377778@nixpkgs.nixlore.dev>
In-Reply-To: <16659@nixpkgs.nixlore.dev>
References: <16659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16659#issuecomment-231377778
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I suggest using sha256 until the next NixOS release comes out? The thing is that no commit that uses sha512 can be backported to stable...
