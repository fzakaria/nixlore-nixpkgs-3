From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-stable segfaults on image upload
Date: Thu, 07 Feb 2019 13:38:25 +0000
Message-ID: <51870.c461421969@nixpkgs.nixlore.dev>
In-Reply-To: <51870@nixpkgs.nixlore.dev>
References: <51870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51870#issuecomment-461421969
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `Version 72.0.3626.81 (Developer Build) (64-bit)` of chromium (not Google Chrome), it does work, but I see when I press the Browse button. 

> Gtk-Message: 17:34:03.414: GtkDialog mapped without a transient parent. This is discouraged.

In `Version 72.0.3626.81 (Official Build) (64-bit)` of Google Chrome it crashes.

Can someone share the exact setup they are using to run Google Chrome without such crashes?
