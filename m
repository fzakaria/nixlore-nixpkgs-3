From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium plugins are broken
Date: Sat, 05 Jul 2014 18:30:15 +0000
Message-ID: <2799.c48093199@nixpkgs.nixlore.dev>
In-Reply-To: <2799@nixpkgs.nixlore.dev>
References: <2799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2799#issuecomment-48093199
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming, adobe flash does not work with chromium. I'm trying to make gnome shell extensions work without success. It just does not load the library in the strace.

Chromium beta doesn't work either. grep mozilla/plugins in the strace is completely empty.
