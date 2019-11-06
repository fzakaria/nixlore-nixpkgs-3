From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv on darwin fails in sandbox
Date: Wed, 06 Nov 2019 22:05:16 +0000
Message-ID: <72938.c550521922@nixpkgs.nixlore.dev>
In-Reply-To: <72938@nixpkgs.nixlore.dev>
References: <72938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72938#issuecomment-550521922
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for that noise. Coming from linux makes darwin bit confusing

https://github.com/NixOS/nixpkgs/pull/58147

this means that I need to add extra sandbox paths to prevents this.
