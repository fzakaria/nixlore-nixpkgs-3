From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Description of localSystem is not helpful
Date: Wed, 31 Oct 2018 23:30:16 +0000
Message-ID: <49510.c434882249@nixpkgs.nixlore.dev>
In-Reply-To: <49510@nixpkgs.nixlore.dev>
References: <49510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49510#issuecomment-434882249
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm open to suggestions for improvements here but TBH I think that's a pretty good description of what localSystem does. As for defaulting to something else, what would you suggest? On macOS we could default to ```localSystem = { system = "x86_64-linux"; }``` but that seems just as arbitrary to me. We support many architectures so the user has to be specific on what they want.
