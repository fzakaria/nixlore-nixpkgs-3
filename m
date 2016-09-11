From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Move to explicit gtk2 and gtk3 choice
Date: Sun, 11 Sep 2016 09:15:41 +0000
Message-ID: <18498.c246170381@nixpkgs.nixlore.dev>
In-Reply-To: <18498@nixpkgs.nixlore.dev>
References: <18498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18498#issuecomment-246170381
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Firefox**: I'm not certain it's ready to be defaulted to GTK3. [There are dozens of open bugs](https://bugzilla.mozilla.org/show_bug.cgi?id=627699) that "block" this upstream; it doesn't seem to be considered high-priority. I must say I have used it with GTK3 for months during the past year and I don't remember any serious problems, but the experience felt slightly worse.

IMHO these renamings aren't an important step, as the 2/3 choice should be explicit anyway. Switching the individual packages is what we should do, **if** there's a consensus that we should generally prefer gtk3 over gtk2 (which I assume).
