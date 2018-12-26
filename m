From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Wed, 26 Dec 2018 04:03:13 +0000
Message-ID: <48637.c449899439@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-449899439
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any suggestions on what to do about https://github.com/elementary/granite/commit/558502d379592bef370baf5f246872c84ee930a2?
This makes `granite` depend on a gsettings key from `wingpanel-indicator-datetime` :curly_loop: 

Fedora currently has this [downstream patch](https://github.com/decathorpe/elementary-nightly-rpms/blob/5c32cf4f22b9fb830f1a39a051eb8b70848e1e0a/sources/granite/01-DateTime-include-clock-format-gsettings-key-here.patch) that resolves it to their standards, though they tried upstreaming it https://github.com/elementary/granite/pull/242.
