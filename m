From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todoist-electron: init at 1.19
Date: Mon, 03 Feb 2020 20:28:20 +0000
Message-ID: <79167.c581602980@nixpkgs.nixlore.dev>
In-Reply-To: <79167@nixpkgs.nixlore.dev>
References: <79167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79167#issuecomment-581602980
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's throwing an error because `at_spi2_atk` is an alias, and ofborg is failing on `allowAliases = false`. I'll force push a change to use the original name.
