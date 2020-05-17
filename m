From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: fix #85694
Date: Sun, 17 May 2020 09:34:08 +0000
Message-ID: <87985.c629769659@nixpkgs.nixlore.dev>
In-Reply-To: <87985@nixpkgs.nixlore.dev>
References: <87985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87985#issuecomment-629769659
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mjlbach Just reproduced on a KDE virtual machine. That seems to be KDE specific for some reason. Can you open an issue?

Yes, I'll do that right now. Just to clarify, even with this patch, we *should* still use `xpra start --daemon=no --fake-xinerama=no` ? I wasn't sure what you meant by yes (my fault for wording my comment ambiguously in the first place).
