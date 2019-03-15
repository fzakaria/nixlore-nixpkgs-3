From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitool: init at A55 and 0.27.0
Date: Fri, 15 Mar 2019 15:59:19 +0000
Message-ID: <57034.c473342758@nixpkgs.nixlore.dev>
In-Reply-To: <57034@nixpkgs.nixlore.dev>
References: <57034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57034#issuecomment-473342758
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. The old engine has some feature which the new one does not, see [here](https://github.com/LongSoft/UEFITool/issues/67#issuecomment-268906461).

However, I seem to have forgotten to install the relevant binaries to actually make use of those features. The version I pushed now fixes that.

Edit: This (potentially) replaces #45963
