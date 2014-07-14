From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent tests failure due to X server not starting
Date: Mon, 14 Jul 2014 12:26:35 +0000
Message-ID: <3214.c48893652@nixpkgs.nixlore.dev>
In-Reply-To: <3214@nixpkgs.nixlore.dev>
References: <3214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3214#issuecomment-48893652
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I guess it is the "modesetting" driver. (Unusual name IMO). Fix at https://github.com/Mathnerd314/nixpkgs/commit/6147c01364eeb0d358ad2eca29482ebb4bd4c06c.
