From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqlitebrowser not building
Date: Wed, 04 Jul 2018 21:50:42 +0000
Message-ID: <42320.c402563846@nixpkgs.nixlore.dev>
In-Reply-To: <42320@nixpkgs.nixlore.dev>
References: <42320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42320#issuecomment-402563846
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg this is basically what I just tried out. I guess that it's way easier for to use qmake, the software supports both and when I look at things like missing `qt5_use_modules` calls (there was a patch in fact, but it doesn't apply onto the latest stable release)

I'm currently testing the application, after that I'll file a patch
