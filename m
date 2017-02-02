From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul-template: 0.14.0 -> 0.18.0
Date: Thu, 02 Feb 2017 08:43:58 +0000
Message-ID: <22332.c276898999@nixpkgs.nixlore.dev>
In-Reply-To: <22332@nixpkgs.nixlore.dev>
References: <22332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22332#issuecomment-276898999
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should still define the platforms, use `platforms.unix` or `platforms.linux ++ platforms.darwin`
