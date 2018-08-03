From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypifw: fix cross 'builds'
Date: Fri, 03 Aug 2018 12:44:47 +0000
Message-ID: <44349.c410242198@nixpkgs.nixlore.dev>
In-Reply-To: <44349@nixpkgs.nixlore.dev>
References: <44349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44349#issuecomment-410242198
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, changing to fixed-output sounds better. Or maybe instead of open-coding the ar + tar, use `dpkg -x`.
