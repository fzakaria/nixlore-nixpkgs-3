From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: `chktex` cannot find its configuration file
Date: Mon, 25 Jan 2021 22:32:00 +0000
Message-ID: <10377.c767156736@nixpkgs.nixlore.dev>
In-Reply-To: <10377@nixpkgs.nixlore.dev>
References: <10377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10377#issuecomment-767156736
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue still persists as of today under the tetex scheme. the addition of the chktex package is mandatory to not get this error.
I was getting this error in emacs:
chktex: WARNING -- Could not find global resource file.
chktex: ERROR -- Illegal verbosity level.

I didn't thought that this was a NixOS related issue so this thread was quite hard to stumble upon.
