From: "gregorburger" <gregorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Mon, 16 Jun 2025 15:28:43 +0000
Message-ID: <79303.c2977093162@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-2977093162
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova have you found out anything about that. I'm currently facing a problem in a project where both Qt5 and Qt6 are used. Qt has include files that are called the same in Qt5 and Qt6, but there is no way to segregate the include paths. Whichever is first in the NIX_CFLAGS_COMPILE is picked and results in compile errors.
