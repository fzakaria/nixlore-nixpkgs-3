From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/keymap: improve keymap tests
Date: Tue, 24 Apr 2018 19:39:29 +0000
Message-ID: <39400.c384054627@nixpkgs.nixlore.dev>
In-Reply-To: <39400@nixpkgs.nixlore.dev>
References: <39400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39400#issuecomment-384054627
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're not dreaming, I saw the error too ... But I doubt someone restarted that job. No idea what happened.

> And I'm not sure it looked to me like a deterministic error. Could it be that the property in question does not exist if we ask too fast?

Maybe. The only thing I found in xdotool doc is that `windowactivate` may not work with all window managers.
