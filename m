From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Directories get opened by Baobab instead of Nautilus from GNOME Shell
Date: Mon, 11 Apr 2016 21:25:05 +0000
Message-ID: <14604.c208569230@nixpkgs.nixlore.dev>
In-Reply-To: <14604@nixpkgs.nixlore.dev>
References: <14604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14604#issuecomment-208569230
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I fixed that while opening directories from nautilus itself. It would have opened them with baobab. I guess something has changed, or gnome-shell isn't picking the mime override. Does it work within nautilus or other applications? Is it only happening in activities?
