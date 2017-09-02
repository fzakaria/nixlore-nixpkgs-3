From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GUI problem on some apps
Date: Sat, 02 Sep 2017 14:01:54 +0000
Message-ID: <27842.c326745773@nixpkgs.nixlore.dev>
In-Reply-To: <27842@nixpkgs.nixlore.dev>
References: <27842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27842#issuecomment-326745773
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any way to start a nix app with a specific theme?

The theme can be set using the environment variable `GTK_THEME`. For instance, in a terminal you can type:

```
$ GTK_THEME=Adwaita uget-gtk &
```
![screenshot_2017-09-02_10-59-40](https://user-images.githubusercontent.com/1217934/29996065-df7fe6be-8fcd-11e7-9f71-8731a1311478.png)
