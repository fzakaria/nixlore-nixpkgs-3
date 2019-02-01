From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs coredumps after update
Date: Fri, 01 Feb 2019 18:26:13 +0000
Message-ID: <23160.c459820050@nixpkgs.nixlore.dev>
In-Reply-To: <23160@nixpkgs.nixlore.dev>
References: <23160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23160#issuecomment-459820050
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was caused by missing schemas and should be fixed by https://github.com/NixOS/nixpkgs/commit/a8785daf0ea794f1791c598c6cac9db3858b45bb
