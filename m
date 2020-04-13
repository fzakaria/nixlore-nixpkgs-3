From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium-vaapi: init
Date: Mon, 13 Apr 2020 21:28:57 +0000
Message-ID: <85076.c613107227@nixpkgs.nixlore.dev>
In-Reply-To: <85076@nixpkgs.nixlore.dev>
References: <85076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85076#issuecomment-613107227
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't test that solution yet, does it work as expected? From the source-code I'd expect that it wouldn't work as that flag is unavailable on Linux by default (see e.g. `chrome://flags/`).

I'm building this now. It seems that `about_flags.cc` is doing UI rendering, so command-line switch should work.
