From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KolourPaint's can not browser the system files (Cannot talk to klauncher)
Date: Sat, 28 Oct 2017 21:24:02 +0000
Message-ID: <28113.c340220813@nixpkgs.nixlore.dev>
In-Reply-To: <28113@nixpkgs.nixlore.dev>
References: <28113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28113#issuecomment-340220813
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TerkiKerel My best suggestion is to find out which kde service/program that supplies the org.kde.klauncher5 service (that is probably a dbus service). Maybe there is some env variable that determines where kde looks for .service files too. (EDIT: guess that would be klauncher :))

I still have to problem here on NixOS running gnome. File dialogs in kde apps does not work. The kde app I use regularly is okular though, so it doesn't bother me enough to research. I'll make sure to post here if I find out somthing in the future though.
