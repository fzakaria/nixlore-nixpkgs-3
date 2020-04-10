From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gnome shell 3.36.1
Date: Fri, 10 Apr 2020 08:02:13 +0000
Message-ID: <84792.c611926837@nixpkgs.nixlore.dev>
In-Reply-To: <84792@nixpkgs.nixlore.dev>
References: <84792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84792#issuecomment-611926837
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, two remaining issues. Looks like the extension app is now activated through dbus or something, so the wrapper is no longer effective. Adding gtk to the search path fixed the issue.

Also forgot about this, but the size of the nixos-graphics in gdm is now wrong for some reason:
![image](https://user-images.githubusercontent.com/71978/78974441-47a75d80-7b12-11ea-960d-c5d0b336a3a6.png)
