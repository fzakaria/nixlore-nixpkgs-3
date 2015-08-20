From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3: calendar and gtkdialog conflict
Date: Thu, 20 Aug 2015 13:39:30 +0000
Message-ID: <9369.c133010875@nixpkgs.nixlore.dev>
In-Reply-To: <9369@nixpkgs.nixlore.dev>
References: <9369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9369#issuecomment-133010875
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we make them depend on `hicolor_icon_theme`? It has a hook to clean those files; maybe there are some other potential advantages?
