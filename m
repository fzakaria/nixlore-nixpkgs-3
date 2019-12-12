From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snippetpixie: init at 1.2.2
Date: Thu, 12 Dec 2019 21:30:57 +0000
Message-ID: <75472.c565195623@nixpkgs.nixlore.dev>
In-Reply-To: <75472@nixpkgs.nixlore.dev>
References: <75472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75472#issuecomment-565195623
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace Thanks for the steps to reproduce the error, I can reproduce, but I also have no idea why it doesn't find the default desktop file that's right there in `./result/share/applications/com.github.bytepixie.snippetpixie.desktop` when running `./result/bin/com.github.bytepixie.snippetpixie`.
> 
> When running the installed version all seems to be fine, I get a properly generated `~/.config/autostart/com.github.bytepixie.snippetpixie.desktop` file based on the original. ¯\_(ツ)_/¯
> 
> For example, I got that shrug above with my `` shrug` `` abbreviation while writing this in Quilter, running in SwayWM, on NixOS 19.09!

Yeah, it has me confused also, should just work.

I think we can add the issue to your tracker and merge, since it does function as expected installed.
cc @jtojnar, am I confusing how works https://valadoc.org/gio-unix-2.0/GLib.DesktopAppInfo.DesktopAppInfo.html?

@ianmjones Could you rewrite your history to https://github.com/NixOS/nixpkgs/pull/75472#discussion_r356797914?
