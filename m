From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgnomeplatform: hardcode gsettings schemas
Date: Sat, 04 Apr 2020 13:21:13 +0000
Message-ID: <83245.c609027564@nixpkgs.nixlore.dev>
In-Reply-To: <83245@nixpkgs.nixlore.dev>
References: <83245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83245#issuecomment-609027564
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar @worldofpeace
Found an issue with this solution:
1) Start i3wm
2) Launch VLC via dmenu
3) Click Media - Open file (Ctrl + O)
Boom - crash!
