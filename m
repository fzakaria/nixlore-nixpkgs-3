From: "BenSchZA" <BenSchZA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: can't click on main screen
Date: Wed, 29 May 2019 09:13:56 +0000
Message-ID: <61493.c496854578@nixpkgs.nixlore.dev>
In-Reply-To: <61493@nixpkgs.nixlore.dev>
References: <61493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61493#issuecomment-496854578
X-GitHub-Login: BenSchZA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar issue. 

# Sequence of events
* Connect external USB-C monitor
* Dock seems to crash, no response to button clicks, not able to open application menu
* Window decorators disappear, all windows unmovable - so seems like window manager crashes

# Technical details
```
            :::::     '::::.:::::             OS: NixOS 19.03.172745.3769819871 
      .......:::::..... ::::::::              Host: XPS 13 9360 
     ::::::::::::::::::. ::::::    ::::.      Kernel: 5.1.5 
    ::::::::::::::::::::: :::::.  .::::'      Uptime: 2 hours, 31 mins 
           .....           ::::' :::::'       Packages: 5681 (nix) 
          :::::            '::' :::::'        Shell: zsh 5.7.1 
 ........:::::               ' :::::::::::.   Resolution: 1920x1080 
:::::::::::::                 :::::::::::::   DE: Pantheon 
 ::::::::::: ..              :::::            WM: Mutter(Gala) 
     .::::: .:::            :::::             Theme: Breeze-Dark [GTK2/3] 
    .:::::  :::::          '''''    .....     Icons: elementary [GTK2/3] 
    :::::   ':::::.  ......:::::::::::::'     Terminal: urxvt 
     :::     ::::::. ':::::::::::::::::'      Terminal Font: Source Code Pro 
            .:::::::: '::::::::::             CPU: Intel i5-8250U (8) @ 3.400GH 
           .::::''::::.     '::::.            GPU: Intel UHD Graphics 620 
          .::::'   ::::.     '::::.           Memory: 5864MiB / 7864MiB
```

Only solution was to restart my laptop.

Will try get logs for this event to include.
