From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: 2019-10-05 -> 2020-03-21
Date: Thu, 09 Apr 2020 15:18:39 +0000
Message-ID: <83193.c611585962@nixpkgs.nixlore.dev>
In-Reply-To: <83193@nixpkgs.nixlore.dev>
References: <83193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83193#issuecomment-611585962
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JoshuaFern you probably have inpurities from your environment. Are you running KDE or some other DE, by any chance? Try running the program within `nix-shell --pure`.
