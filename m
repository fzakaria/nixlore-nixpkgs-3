From: "hagmonk" <hagmonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-unfree: Cannot build with kernel 4.{2, 3}
Date: Wed, 13 Apr 2016 17:01:47 +0000
Message-ID: <9903.c209546582@nixpkgs.nixlore.dev>
In-Reply-To: <9903@nixpkgs.nixlore.dev>
References: <9903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9903#issuecomment-209546582
X-GitHub-Login: hagmonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer if you read #13749 you'll see that the amd-non-free package has replaced the ati_unfree package. I simply switched to that package, did a cold reboot, and everything is now fine. I'm actually not sure if I'm properly using the driver at this point (X.0.log is complaining about missing modules), but nixos definitely rebuilt things ok, and the extreme scrolling lag I was seeing in urxvt is now gone.
