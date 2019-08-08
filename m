From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Thu, 08 Aug 2019 12:39:18 +0000
Message-ID: <65399.c519500603@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-519500603
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to fix `notepadqq`, but apparently the wrapper does not pick up the necessary plugins (no `QT_PLUGIN_PATH`). Any ideas what I am doing wrong?
Resolved: The executable was a bash script.
