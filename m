From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd Capabilities issue
Date: Sat, 26 Mar 2016 16:47:53 +0000
Message-ID: <11184.c201891033@nixpkgs.nixlore.dev>
In-Reply-To: <11184@nixpkgs.nixlore.dev>
References: <11184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11184#issuecomment-201891033
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At any rate, you're probably better served by `proxy_pass`ing from nginx to transmission than exposing transmission to `*:80` directly.
