From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening luks devices fails when all have keyfiles set
Date: Wed, 11 Oct 2017 19:34:27 +0000
Message-ID: <29142.c335923038@nixpkgs.nixlore.dev>
In-Reply-To: <29142@nixpkgs.nixlore.dev>
References: <29142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29142#issuecomment-335923038
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp I'm actually quite new to NixOS and I guess it's mainly a question whether it fits the "NixOS style". At the moment it doesn't need external dependencies, and I'm not sure, if modules should strive for that. On the other hand I personally think that systemd-cryptsetup-generator seems to fit the usecase. Do you think it can replicate everything that the current module can do?
