From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Tue, 06 Nov 2018 02:10:04 +0000
Message-ID: <48637.c436106586@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-436106586
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Compiling finished without problems. It took over 22 hours on an old 4 core (+HT) i7.

I just setup https://elementary.cachix.org when I read this.

> The 27" display has a resolution of 2560 by 1440 pixels. The proportion of elements in greeter looks ok, but the Avatar and font is also broken.

That confirms my suspicion that this only happens when the resolution isn't 1920x1080. 
(see current issues in the op). Also you'll notice the greeter doesn't have any wingpanel indicators.

> Another thing i noticed is that the plank doc don't have the elementary theme but the default theme.

The gsettings override makes it `Gtk+` so maybe check if it's set to that, and look at the debug output too.

Btw thanks for the pictures :smile:
