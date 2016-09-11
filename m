From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Move to explicit gtk2 and gtk3 choice
Date: Sun, 11 Sep 2016 09:24:03 +0000
Message-ID: <18498.c246170694@nixpkgs.nixlore.dev>
In-Reply-To: <18498@nixpkgs.nixlore.dev>
References: <18498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18498#issuecomment-246170694
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW @aske and I had an idea that maybe we want to remove `gtk` alias at all, like we have with Qt.

@vcunat It would be nice to have some list of packages supporting both GTKs that we should check. I can enlist DeaDBeeF but it's already GTK3 by default. Don't remember any others...

Also we indeed shouldn't switch Firefox if it's still immature -- thanks for the remark.
