From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx do not build because fcitx-qt5 is missing
Date: Thu, 02 Mar 2017 23:07:57 +0000
Message-ID: <23395.c283812298@nixpkgs.nixlore.dev>
In-Reply-To: <23395@nixpkgs.nixlore.dev>
References: <23395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23395#issuecomment-283812298
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. I will look into this.
It seems that `qt5.fcitx-qt5` changed for `libsForQt5.fcitx-qt5`, will test and make a PR when I get it working.
