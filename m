From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Sat, 27 Jan 2018 18:17:20 +0000
Message-ID: <34188.c361003809@nixpkgs.nixlore.dev>
In-Reply-To: <34188@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#issuecomment-361003809
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using the service for some time now and there doesn't seem to be any problem with the base, and if I add a new module to the configuration file I get a clear error message about what is missing, and so far I could get the modules working I tried (dark sky by creating a package for python-forecastio and webostv by creating one for pylgtv). Thank you for the great work! :)

A question, where should modules/extraPackages go? Simply inside python-modules or should there be a separate folder inside home-assistant's? I think most of these python packages are used exclusively for home-assistant and in the long run a virtualenv sort of solution would be ideal.
