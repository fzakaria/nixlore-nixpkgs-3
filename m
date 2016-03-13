From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice crashes when trying to open or save file
Date: Sun, 13 Mar 2016 18:01:28 +0000
Message-ID: <13452.c196013132@nixpkgs.nixlore.dev>
In-Reply-To: <13452@nixpkgs.nixlore.dev>
References: <13452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13452#issuecomment-196013132
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I filed a bug re this on the libreoffice tracker.  Was advised to use this command, which works for me on unstable (which still has the bug for others and not just me I hope):

`SAL_USE_VCLPLUGIN=gtk soffice`
