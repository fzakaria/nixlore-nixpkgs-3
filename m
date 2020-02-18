From: "r-darwish" <r-darwish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go get breaks with "ld: framework not found CoreFoundation"
Date: Tue, 18 Feb 2020 13:40:24 +0000
Message-ID: <80177.c587464859@nixpkgs.nixlore.dev>
In-Reply-To: <80177@nixpkgs.nixlore.dev>
References: <80177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80177#issuecomment-587464859
X-GitHub-Login: r-darwish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense. However, I'm not sure which library should I add to `buildInputs` as `CoreFoundation` is a macOS system library, isn't it?

Also, should I close this issue if it's not really a bug?
