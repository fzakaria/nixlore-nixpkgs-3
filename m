From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some programs ignoring my gtk theme
Date: Mon, 13 Apr 2020 22:10:10 +0000
Message-ID: <85135.c613122216@nixpkgs.nixlore.dev>
In-Reply-To: <85135@nixpkgs.nixlore.dev>
References: <85135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85135#issuecomment-613122216
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can test it with:
> 
> ```
> env GTK_THEME=Adwaita:dark transmission-remote-gtk
> ```

This works! It actually shows up dark when launched this way. It seems to work for lxappearance and pcmanfm as well.
![2020-04-13-170900_grim](https://user-images.githubusercontent.com/3146494/79165805-83a82000-7da9-11ea-9683-bee3272286f6.png)

So, didn't have to change any packages, just this environment variable. Thank you for the help. Is this not a bug then? Will everyone on Wayland have to do this?
