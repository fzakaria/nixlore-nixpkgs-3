From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_In_`lib/trivial/makeExtensible*`_allow_extender?= =?utf-8?q?s_to_refer_to_refixer_=E2=80=A6?=
Date: Fri, 16 Dec 2016 08:14:09 +0000
Message-ID: <20927.c267540438@nixpkgs.nixlore.dev>
In-Reply-To: <20927@nixpkgs.nixlore.dev>
References: <20927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20927#issuecomment-267540438
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp so that then also covers my second comment, right?

> Also, I don't know whether it is possible, but there should be a 'straightforward' way to exclude configuration. E.g., if I test something locally it might not work elsewhere because of some setting in ~/.nixpkgs/config.nix. This is out of scope for this issue, but still something to keep in mind.

Anyway, I'm fine using the snippet you show. The docs just need to be updated to include this, because it is quite an important feature I would argue.
