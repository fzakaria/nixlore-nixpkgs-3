From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apvlv: copy main_menubar.glade to out dir
Date: Sun, 04 Jun 2017 10:02:41 +0000
Message-ID: <26368.c306030519@nixpkgs.nixlore.dev>
In-Reply-To: <26368@nixpkgs.nixlore.dev>
References: <26368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26368#issuecomment-306030519
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapGAppsHook was also missing, fixed in 8ddf6f97c5edb1a605eaa626e6635b3f73d7b27a

Otherwise it crashes when a file dialog is opened.
