From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita 4.0.0 doesn't start
Date: Mon, 26 Mar 2018 21:20:24 +0000
Message-ID: <37771.c376315574@nixpkgs.nixlore.dev>
In-Reply-To: <37771@nixpkgs.nixlore.dev>
References: <37771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37771#issuecomment-376315574
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like might be classic qt-versions-conflict since a)it uses Qt b)it mysteriously crashes on launch and c)cannot be reproduced elsewhere.

Try searching for issues on the subject for more information-- and to fix try ensuring you don't have applications installed trying to use different versions of Qt.
