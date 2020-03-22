From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Sun, 22 Mar 2020 15:14:07 +0000
Message-ID: <81079.c602223621@nixpkgs.nixlore.dev>
In-Reply-To: <81079@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#issuecomment-602223621
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry :sweat_smile:
Gnome Extensions:
> The settings of extension text_translator@awamper.gmail.com had an error:
> ```
> Error: Requiring Clutter, version none: Typelib file for namespace 'Clutter' (any version) not found
> ```
>
> Stack trace:
>```
>@/home/greg/.local/share/gnome->shell/extensions/text_translator@awamper.gmail.com/utils.js:10:17
>@/home/greg/.local/share/gnome->shell/extensions/text_translator@awamper.gmail.com/prefs.js:8:15
>get prefsModule@resource:///org/gnome/shell/extensionPrefs/main.js:733:13
>_showPrefs@resource:///org/gnome/shell/extensionPrefs/main.js:174:13
>openPrefs@resource:///org/gnome/shell/extensionPrefs/main.js:159:24
>_init/<@resource:///org/gnome/shell/extensionPrefs/main.js:600:62
>main@resource:///org/gnome/shell/extensionPrefs/main.js:762:23
>@<main>:1:48
>```
