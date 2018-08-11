From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.21.1 -> 0.22.0
Date: Sat, 11 Aug 2018 15:36:42 +0000
Message-ID: <44882.c412282760@nixpkgs.nixlore.dev>
In-Reply-To: <44882@nixpkgs.nixlore.dev>
References: <44882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44882#issuecomment-412282760
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made some changes (including changes to all-packages.nix).

Now I'm much more interested in roguelikes such as IVAN or NetHack. So I wouldn't want to spend a lot of time on crawl. However, this time (0.22.0) the crawl-tiles interface looks great  :smiley: 

The serious problem is that the file **init.txt**, which defines the crawl configuration (including language), is loading from the nix store. Crawl shows the path to the used **init.txt** immediately after loading on the main screen of the app.Thus, it is not possible to play with a configuration other than the default :disappointed: But I'm not ready to take on this problem  :wink:
