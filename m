From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clamav privatetmp
Date: Sun, 31 Dec 2017 15:04:11 +0000
Message-ID: <33228.c354608506@nixpkgs.nixlore.dev>
In-Reply-To: <33228@nixpkgs.nixlore.dev>
References: <33228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33228#issuecomment-354608506
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the motivation is only to share files/whatnot with another daemon, you could try making them share namespace(s) or something. That seems stronger than exposing the system `/tmp`.
