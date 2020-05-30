From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Sat, 30 May 2020 16:39:17 +0000
Message-ID: <88012.c636355218@nixpkgs.nixlore.dev>
In-Reply-To: <88012@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#issuecomment-636355218
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this in-depth review ! I will do all this when I can.

As for the version, have a look at https://git.nuegia.net/webbrowser.git/ . There are currently two tags : 28.8.4 and 29.0.0rc1, so you might think that I can just use the 28.8.4 version. But now open the `webbrowser-28.8.4.tar.gz` or whatever archive from this tag and look at the content : it is the content of https://git.nuegia.net/webbrowser.git/tree/webbrowser and not https://git.nuegia.net/webbrowser.git/tree/ (noticed that there is no `mach` file ?). After seeing that I contacted the author of webbrowser so that he builds tags of the project root, not just containing the `webbrowser` directory, and so came the 29.0.0rc1. So in short, I can only package the 29.0.0rc1 version until he releases version 29.
