From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pluma: init at 1.18.2
Date: Mon, 07 Aug 2017 09:29:40 +0000
Message-ID: <27984.c320616121@nixpkgs.nixlore.dev>
In-Reply-To: <27984@nixpkgs.nixlore.dev>
References: <27984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27984#issuecomment-320616121
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.19.x seems to be development versions. Only `atril` is using it. It has been added by someone else. The other packages are at 1.18.x, which is the stable version. Some of them receive minor updates. Therefore the minor version _x_ is not the same for all of them.

So I agree to use the same major stable versions for the mate packages, with the latest minor version available for each of them. Therefore `atril` would be downgraded to version 1.18.0.

I want to (slowly) add more mate applications until the desktop is complete.
