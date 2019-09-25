From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl-gui: init at 0.4
Date: Wed, 25 Sep 2019 06:18:22 +0000
Message-ID: <69343.c534871601@nixpkgs.nixlore.dev>
In-Reply-To: <69343@nixpkgs.nixlore.dev>
References: <69343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69343#issuecomment-534871601
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it briefly and thought it worked. I did see the downloading youtube-dl but then it went away when I added `youtube-dl` to propagated build inputs. Maybe mine had just managed to already download it and it needs to be added to the path instead. I'll have an investigate
