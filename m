From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-flash: init -> 1.8 (plus dependency django 1.3.7)
Date: Mon, 30 May 2016 14:43:06 +0000
Message-ID: <15831.c222506905@nixpkgs.nixlore.dev>
In-Reply-To: <15831@nixpkgs.nixlore.dev>
References: <15831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15831#issuecomment-222506905
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leenaars typically I would say it's a good thing to keep all Python libraries/packages in `python-packages.nix`. Django 1.3 and this other package are however very old already, and so I think you should keep them in the expression you're going to use these packages in, and not here in `python-packages.nix`
