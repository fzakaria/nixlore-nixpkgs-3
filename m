From: "skrzyp" <skrzyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK themes and icons can be selected, but not loading.
Date: Fri, 23 Feb 2018 22:43:50 +0000
Message-ID: <13537.c368159909@nixpkgs.nixlore.dev>
In-Reply-To: <13537@nixpkgs.nixlore.dev>
References: <13537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13537#issuecomment-368159909
X-GitHub-Login: skrzyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I just noticed during the test drive of NixOS 17.09 after about two years, the problem still exist.

Every time I choose icon theme added to the user environment (via `nix-env -i`) or system (via `environment.systemPackages`) it shows previously selected theme without any changes.

For GTK2/3 themes, when I try to switch on any of these, I'm getting something like the default GTK (Raleigh) theme (used on Windows platform, for example) with colors set from newly selected one, but somewhat ommiting all the CSS it has.

Logging off and on does not resolve this, sadly.

I don't want to be rude or offending, but I want to ask – why such simple problem can't be fixed? I see there's a massive work put into the development of NixOS and Nixpkgs, but such little bug still resist, and many new or less-knowledgeable users can be easily took off. 

Of course majority of developers here are using i3/dwm/something-wm and Emacs running constantly and rarely seeing ~the light of sun~ any other GUI applications. But there are also "desktop" users who want their windows and icons look as they used to be on other Linux distributions. Is that so hard?
