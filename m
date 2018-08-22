From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Wed, 22 Aug 2018 15:57:38 +0000
Message-ID: <45432.c415084097@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-415084097
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhipple @dtzWill  the  `lua` related error you both encountered once building `texlive.bin` may be non-deterministic and caused by parallel building. I don't think it's worth investigating for now (and don't want to turn off parallel builds just yet) but let's keep it in mind.
