From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail firefox desktop
Date: Sun, 01 Jan 2017 22:00:23 +0000
Message-ID: <21413.c269921511@nixpkgs.nixlore.dev>
In-Reply-To: <21413@nixpkgs.nixlore.dev>
References: <21413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21413#issuecomment-269921511
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expression basically does overwrite the original expression, almost as if you did it in that file directly, but you have to add code that actually replaces that file, e.g. during `postInstall` phase.
