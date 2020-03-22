From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Sun, 22 Mar 2020 14:06:28 +0000
Message-ID: <81079.c602205896@nixpkgs.nixlore.dev>
In-Reply-To: <81079@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#issuecomment-602205896
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I was on gnome 3.34thinking it was 3.36 when I tested @jtojnar, now I'm really on gnome 3.36 and the extension is with an error requiring `Clutter` :pensive: 
![image](https://user-images.githubusercontent.com/7820865/77251443-24814080-6c2d-11ea-8a0b-4941450e2b50.png)

I also found this on `journalctl`
![image](https://user-images.githubusercontent.com/7820865/77251526-8d68b880-6c2d-11ea-9a02-2bfec85e131d.png)

Should I open an issue to the upstream? It already has this issue for [gnome 3.36](https://github.com/gufoe/text-translator/issues/44)
