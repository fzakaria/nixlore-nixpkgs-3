From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cdemu packages and module
Date: Tue, 10 Feb 2015 12:20:54 +0000
Message-ID: <6278.c73690634@nixpkgs.nixlore.dev>
In-Reply-To: <6278@nixpkgs.nixlore.dev>
References: <6278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6278#issuecomment-73690634
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's propagated no need to add glib yes. If you want an icon by default you must depend on something :) Otherwise leave it as is. You would need gnome-icon-theme-symbolic also. See other gnome apps for `$XDG_ICON_DIRS`.
