From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: Configurable download directory permissions
Date: Sun, 23 Feb 2020 21:32:52 +0000
Message-ID: <70542.c590118739@nixpkgs.nixlore.dev>
In-Reply-To: <70542@nixpkgs.nixlore.dev>
References: <70542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70542#issuecomment-590118739
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, this is indeed not very practical, I will have to fix that, thanks for pointing that out.

I guess we could add a check if the directory already exists and chmod it only then or do it in an activationScript.
