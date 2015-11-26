From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Thu, 26 Nov 2015 09:58:29 +0000
Message-ID: <11254.c159864590@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-159864590
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iyzsong As I tested so far, there are some issues with fcitx and qutebrowser that is a qt5 application using `pyqt5`.  On my dev env, I have some problems with uim and Qt applications.
Toolkits modules seems a little tricky to make work and are quite tedious to test.

I would suggest to test each input method and engine on a different set of applications (Qt, GTK, ..), and if possible gather some feedback from multiple users to be sure it is working before further merging to master.
