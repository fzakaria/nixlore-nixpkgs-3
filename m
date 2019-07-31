From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird segfaults on NixOS
Date: Wed, 31 Jul 2019 16:10:05 +0000
Message-ID: <65563.c516916614@nixpkgs.nixlore.dev>
In-Reply-To: <65563@nixpkgs.nixlore.dev>
References: <65563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65563#issuecomment-516916614
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that can't be right. This is what it tells me every time I open it:

![thunderbird-daily](https://user-images.githubusercontent.com/10156748/62228420-88f94200-b3b5-11e9-96e4-bccea7bb677a.png)

It's also clearly branded "**Thunderbird** Daily" everywhere. Probably this version simply doesn't support debranding, because being "Daily" already overrides the branding.

EDIT: Actually, it clearly _can_ be right, if it's simply a bug in upstream's debranded build...
