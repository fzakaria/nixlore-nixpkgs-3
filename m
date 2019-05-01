From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The name org.freedesktop.fwupd was not provided by any .service files
Date: Wed, 01 May 2019 10:19:37 +0000
Message-ID: <60619.c488250874@nixpkgs.nixlore.dev>
In-Reply-To: <60619@nixpkgs.nixlore.dev>
References: <60619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60619#issuecomment-488250874
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nevermind, I had to use `services.fwupd.enable = true;` :s
