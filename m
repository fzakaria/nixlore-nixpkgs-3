From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Mon, 25 Jun 2018 18:40:20 +0000
Message-ID: <42060.c400053610@nixpkgs.nixlore.dev>
In-Reply-To: <42060@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#issuecomment-400053610
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay giving up on gcc-arm-embedded for now because it definitely require more information than I originally thought. We now just remove:

- mentor
- avr

and the arm-frc-linux-gnueabi stuff is already removed so we provide aliases for it too.
