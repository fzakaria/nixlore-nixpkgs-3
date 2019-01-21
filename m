From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something happened to some part of font rendering on 17.09
Date: Mon, 21 Jan 2019 19:31:43 +0000
Message-ID: <31294.c456178621@nixpkgs.nixlore.dev>
In-Reply-To: <31294@nixpkgs.nixlore.dev>
References: <31294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31294#issuecomment-456178621
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note that this seems to be the same issue as in #22719 and #25639.  I almost wonder if there is a broken underlying AA library somewhere that Java is using.

Here is a report of the same sort of issue happening on a system level in an [earlier version of Ubuntu](https://askubuntu.com/questions/584922/how-do-i-fix-fonts-not-rendering-and-missing-letters).
