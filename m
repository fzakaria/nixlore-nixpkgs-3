From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Mon, 20 Apr 2015 11:26:31 +0000
Message-ID: <7357.c94428123@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-94428123
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas the nixos service is self-contained (minus some other stuff), anything else including additional software is up to you.

Thanks for testing. Also you shouldn't need the gnome_icon_theme override anymore.

EDIT: ah ok I see what you mean @bendlas by not self-contained... indeed e.g. gnome-pomodoro is referring explicitly to gnome3_12... will fix that
