From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable iwd support in networkmanager build
Date: Sun, 02 Sep 2018 12:02:21 +0000
Message-ID: <45762.c417925867@nixpkgs.nixlore.dev>
In-Reply-To: <45762@nixpkgs.nixlore.dev>
References: <45762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45762#issuecomment-417925867
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: I take back the closure size part, I digged a bit deeper and for some reason the version I compiled with iwd support pulls in a newer version of polkit (which depends on a vastly newer and larger spidermonkey). This is responsible for the increase in closure size and probably unrelated.
