From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Mon, 18 May 2015 11:43:30 +0000
Message-ID: <7357.c103027982@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-103027982
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for packaging it!

Small issues:
The gnome-tweak-tool refuses to save unless you mkdir ~/.config/gtk-3.0 first.
Also I think it's missing some options here and there:
![image](https://cloud.githubusercontent.com/assets/3359345/7680127/5b6fa3e8-fd5b-11e4-9165-a091e784fcba.png)
(Had same problem with Gnome 3.12 so not really a regression..)
