From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent tests failure due to X server not starting
Date: Mon, 14 Jul 2014 07:44:14 +0000
Message-ID: <3214.c48873008@nixpkgs.nixlore.dev>
In-Reply-To: <3214@nixpkgs.nixlore.dev>
References: <3214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3214#issuecomment-48873008
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314 good catch, so X does not work with bochs because X does not have a driver for this new bochs? I'm a little clueless on how these things work :) What should be the best solution here? Don't hardcode vesa?

You can see what driver is being used by running any X nixos test. You should see some log from X.
