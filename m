From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Generating AppStream Metadata
Date: Wed, 29 Jul 2020 03:44:46 +0000
Message-ID: <15932.c665413433@nixpkgs.nixlore.dev>
In-Reply-To: <15932@nixpkgs.nixlore.dev>
References: <15932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15932#issuecomment-665413433
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still need this.

Since we'll soon have a working packagekit nix backend with https://github.com/NixOS/nixpkgs/pull/94055  so this makes it extra desirable to have. 

Not sure about making a home grown solution, it does seem more standard to use the tool other downstreams use https://github.com/ximion/appstream-generator/, the only real hurdle there is writing the backend which needs to be in DLang. And I believe it remains that it will need to be published into the channel.
