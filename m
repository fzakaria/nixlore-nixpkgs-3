From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce mixer applet does not work
Date: Thu, 23 Oct 2014 11:25:36 +0000
Message-ID: <4563.c60224881@nixpkgs.nixlore.dev>
In-Reply-To: <4563@nixpkgs.nixlore.dev>
References: <4563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4563#issuecomment-60224881
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output package otherwise doesn't even depend on gstreamer in any way (apart from the variable). Just setting a variable should not make a difference. I fell like I'm missing something.
