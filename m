From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: seperate weechat-unwrapped from wrapper
Date: Wed, 05 Dec 2018 12:35:54 +0000
Message-ID: <44102.c444470305@nixpkgs.nixlore.dev>
In-Reply-To: <44102@nixpkgs.nixlore.dev>
References: <44102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44102#issuecomment-444470305
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `weechat.override {configure = …;}` still works the same, bar the `null` value which wasn't documented, I don't see any documentation changes necessary. Thanks for the PR and sorry it took so long to go through :)
