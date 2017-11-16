From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_tegra: init
Date: Thu, 16 Nov 2017 09:04:15 +0000
Message-ID: <31452.c344858795@nixpkgs.nixlore.dev>
In-Reply-To: <31452@nixpkgs.nixlore.dev>
References: <31452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31452#issuecomment-344858795
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least when I tried in my kernel repo, `git fetch` for me said `for-next` got rebased since I last fetched it:
````
From git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux
 * [new branch]                for-4.14/arm/core              -> tegra/for-4.14/arm/core
...etc...
 * [new branch]                for-4.15/thermal               -> tegra/for-4.15/thermal
 + 07bb9460b188...ec0c973f47c7 for-next                       -> tegra/for-next  (forced update)
````
