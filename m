From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: init at 2.32
Date: Wed, 21 Feb 2018 08:37:43 +0000
Message-ID: <34687.c367250948@nixpkgs.nixlore.dev>
In-Reply-To: <34687@nixpkgs.nixlore.dev>
References: <34687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34687#issuecomment-367250948
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I read the config file, it uses ```wmctrl``` using the ```_internal``` command (which is what we substitute for a full path name) for most things as it works on both wayland and X whereas ```xdotool``` is X only. 

If somebody wants to do more, they can always wrap it accordingly.
