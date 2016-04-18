From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages: remove kernelHeaders
Date: Mon, 18 Apr 2016 12:25:14 +0000
Message-ID: <14784.c211357313@nixpkgs.nixlore.dev>
In-Reply-To: <14784@nixpkgs.nixlore.dev>
References: <14784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14784#issuecomment-211357313
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so it should be okay just use the newest header package.

Well, yes. But the latest `linuxHeaders` package we currently have is `linuxHeaders_3_18`, so there is some value in using e.g. `linuxPackages_4_4.kernelHeaders`.
