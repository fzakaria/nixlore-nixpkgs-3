From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kmail: init at 17.04.0
Date: Fri, 12 May 2017 16:18:31 +0000
Message-ID: <20576.c301121237@nixpkgs.nixlore.dev>
In-Reply-To: <20576@nixpkgs.nixlore.dev>
References: <20576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20576#issuecomment-301121237
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `breeze-icons` does not help. I'm not running gtk, but luminence desktop. That is just to see if kmail works fine in a non-kde environment. Normally, I do run kmail under plasma.

I'm now recompiling akonadi with a oxygen-icons5 as a propagated build input.
