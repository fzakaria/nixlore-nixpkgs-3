From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot with LVM + LUKS
Date: Sun, 07 Jan 2018 11:52:45 +0000
Message-ID: <33565.c355817146@nixpkgs.nixlore.dev>
In-Reply-To: <33565@nixpkgs.nixlore.dev>
References: <33565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33565#issuecomment-355817146
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the photo, it looks like device mapper and LVM are started *after* asking for passphrases, whereas I would need LVM *before* asking for passphrases. Could this be the reason? Any idea how to fix?
