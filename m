From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnash: init at 0.8.11-2017-03-08 [WIP]
Date: Tue, 27 Jun 2017 21:18:49 +0000
Message-ID: <26620.c311488574@nixpkgs.nixlore.dev>
In-Reply-To: <26620@nixpkgs.nixlore.dev>
References: <26620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26620#issuecomment-311488574
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's pretty good. The mp3 codec not working it's probably a issue within gstreamer itself and it's not critical as ffmpeg works fine. I would like the openGL renderer tested by someone else: it causes heavy artifacts and it's completely unusable so I disabled it but maybe it's a problem limited to my driver.
