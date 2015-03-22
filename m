From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sun, 22 Mar 2015 18:07:03 +0000
Message-ID: <6883.c84667832@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84667832
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 Well, that's what I'm saying: none of the KF5 apps are using `.kde5`! They're all putting their settings in `$HOME/.config`. Looking in my own `$HOME/.kde5`, it only contains settings for applications that are still using `kdelibs-4`, i.e. that haven't been ported to Frameworks yet.
