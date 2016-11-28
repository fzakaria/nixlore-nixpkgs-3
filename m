From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flask: 0.10.1 -> 0.11.1
Date: Mon, 28 Nov 2016 08:51:39 +0000
Message-ID: <20590.c263214784@nixpkgs.nixlore.dev>
In-Reply-To: <20590@nixpkgs.nixlore.dev>
References: <20590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20590#issuecomment-263214784
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently octoprint devs choose to always pin a flask version. They've introduced 0.10 in https://github.com/foosel/OctoPrint/commit/261f6709a319b8464148a52fb233e7171988ee70, which is well before 0.11 was released. 

A quick scan of the 0.11 release notes doesn't show any breaking changes, just new features. Therefore, I think patching the setup.py to allow any flask version will result in a working octoprint.
