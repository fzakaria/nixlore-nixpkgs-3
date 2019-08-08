From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Thu, 08 Aug 2019 03:27:18 +0000
Message-ID: <65399.c519348162@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-519348162
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to update flent (a python application using pyqt) to latest release. I've got the output working by running `wrapQtApp` in `postFixup`, but this new version wants to try running the gui as part of the tests. I've skipped that test to verify `postFixup` thing works but I'd rather not drop that test. How can I do the equivalent for running `buildPythonApplication` tests?
