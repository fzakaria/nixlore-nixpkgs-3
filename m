From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium plugins are broken
Date: Sat, 05 Jul 2014 19:25:29 +0000
Message-ID: <2799.c48094421@nixpkgs.nixlore.dev>
In-Reply-To: <2799@nixpkgs.nixlore.dev>
References: <2799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2799#issuecomment-48094421
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They can't work due to https://bugzilla.gnome.org/show_bug.cgi?id=728001 , unless somebody is going to patch chromium. It's because they didn't port the plugins api to the new Aura backend.

Also see https://bugs.archlinux.org/task/40676?opened=18595&type%5B0%5D=&sev%5B0%5D=&due%5B0%5D=&cat%5B0%5D=&status%5B0%5D=open&percent%5B0%5D=&reported%5B0%5D=

We have to raise an error when trying to use mozilla plugins in chromium.
