From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: init at 1.10.1
Date: Wed, 16 Jan 2019 13:42:34 +0000
Message-ID: <53990.c454782832@nixpkgs.nixlore.dev>
In-Reply-To: <53990@nixpkgs.nixlore.dev>
References: <53990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53990#issuecomment-454782832
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> esphomeyaml is the old name. It's just esphome (or ESPHome)

I think there are two components to ESPHome:
* esphomelib, the C++/Arduino libraries
* esphomeyaml, for configuring said libraries

I'm packaging the second one.
