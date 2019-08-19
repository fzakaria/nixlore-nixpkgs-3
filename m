From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btanks: patching away wrong lua library
Date: Mon, 19 Aug 2019 13:00:10 +0000
Message-ID: <66852.c522562758@nixpkgs.nixlore.dev>
In-Reply-To: <66852@nixpkgs.nixlore.dev>
References: <66852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66852#issuecomment-522562758
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems like there were builds for macos https://sourceforge.net/projects/btanks/files/ so maybe revert the platform change and someone on mac can unbreak it later.

I think it is better the way around, we can have it build for linux only and if someone would like to maintain it for darwin, they can add the support (very little probability).
