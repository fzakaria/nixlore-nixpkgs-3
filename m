From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt webkit for qt4 is very old, upgrade to community version of qtwebkit for qt4
Date: Fri, 05 Jun 2015 20:58:55 +0000
Message-ID: <8187.c109436949@nixpkgs.nixlore.dev>
In-Reply-To: <8187@nixpkgs.nixlore.dev>
References: <8187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8187#issuecomment-109436949
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the concrete issue is that an extension to blink has been developed and is about to be released as foss. The extension lets you edit collaboratively on a text document while doing chat or voip call, via the same connection. This is using webodf.
Unfortunately, the webkit in qt4 is not up to the task.
