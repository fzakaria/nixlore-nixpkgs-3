From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde5.konversation: init at 1.6
Date: Tue, 19 Jan 2016 11:43:09 +0000
Message-ID: <12471.c172826060@nixpkgs.nixlore.dev>
In-Reply-To: <12471@nixpkgs.nixlore.dev>
References: <12471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12471#issuecomment-172826060
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel because this application is not part of KDE Apps I chose not to add it there but instead add an additional version to the konversation folder. I copied some parts out of kde-app.nix, because I couldn't use that function. Is the current attribute path fine, or should I add it to the `kde5` set?

Also, it worked with `nix-shell` but not with the `--pure` flag

```
"Session bus not found\nTo circumvent this problem try the following command (with Linux and bash)\nexport $(dbus-launch)"
```
