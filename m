From: "Azulinho" <Azulinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Master builds failing No space left on device
Date: Sun, 05 Jun 2016 15:59:38 +0000
Message-ID: <15987.c223821113@nixpkgs.nixlore.dev>
In-Reply-To: <15987@nixpkgs.nixlore.dev>
References: <15987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15987#issuecomment-223821113
X-GitHub-Login: Azulinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disclaimer: ops person here

"Such transient problems happen occasionally"
Leads me to think that is related to the number of concurrent builds running that would sometimes exceed the available disk space.
Fat packages with a lot of dependencies would probably cause this issue every so often,
kde414 packages seem a bit guilty
https://hydra.nixos.org/build/36631521/nixlog/1/tail-reload
