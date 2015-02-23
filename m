From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplify (and fix) settings for transmission module
Date: Mon, 23 Feb 2015 18:06:39 +0000
Message-ID: <6540.c75597048@nixpkgs.nixlore.dev>
In-Reply-To: <6540@nixpkgs.nixlore.dev>
References: <6540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6540#issuecomment-75597048
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does transmission say if you try to update its configuration from the webUI, now that its config is no longer writeable?

I'm actually a bit ambivalent towards this change. On one side, it is arguably more correct, but on the other, I sort of like the way the current module allows to change certain settings in the webUI.

I guess if the webUI is still useable for quick and dirty configuration changes (which are reset when the service restarts), then +1.
