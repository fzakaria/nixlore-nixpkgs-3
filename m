From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Language packs for pkgs.firefoxWrapper
Date: Sun, 08 Apr 2018 16:48:39 +0000
Message-ID: <3541.c379564423@nixpkgs.nixlore.dev>
In-Reply-To: <3541@nixpkgs.nixlore.dev>
References: <3541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3541#issuecomment-379564423
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The language pack is not present in Addons, however hitting "Get addons" and then on the bottom "More addons", and then navigating at the top of website to "More>" then "Dictionaries and Language packs" allows to select the pack and install.

Edit: nevermind, the language pack setting is not respected, the language is always en_US, even if localectl says otherwise.
```
# localectl status
   System Locale: LANG=ru_RU.UTF-8
       VC Keymap: de
      X11 Layout: gb,de,ru
       X11 Model: pc104
     X11 Options: eurosign:e,variant:de

```

Also, it would be very neat if language packs would listen to locale and pull the packs automatically depending on "i18n.supportedLocales" setting.
