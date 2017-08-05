From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] efl: add version 1.20.2
Date: Sat, 05 Aug 2017 18:24:52 +0000
Message-ID: <27941.c320461921@nixpkgs.nixlore.dev>
In-Reply-To: <27941@nixpkgs.nixlore.dev>
References: <27941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27941#issuecomment-320461921
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Check the Travis log, this seems to break `ephoto`

I have asked on #e and have got the answer:

> yeah there was a wrong include in ephoto, it should work for ephoto-git

[Ephoto: Remove unnecessary header.](https://git.enlightenment.org/apps/ephoto.git/commit/?id=b76a54bd3ee93fe9d529e577251a1d5fc6b32d1a)

But apparently it does not work.
