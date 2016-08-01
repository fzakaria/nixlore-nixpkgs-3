From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: journalctl refuses to read user logs
Date: Mon, 01 Aug 2016 10:32:30 +0000
Message-ID: <16954.c236546101@nixpkgs.nixlore.dev>
In-Reply-To: <16954@nixpkgs.nixlore.dev>
References: <16954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16954#issuecomment-236546101
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce it either. On `16.03.1165.f5bcd93 (Emu)` I added a new unprivileged user as well, but it turns out different than @bjornfor. `journalctl --user-unit foo` gives me the same warning about not being in 'adm' or 'wheel' but `-- No entries --` instead of the permission error
