From: "6AA4FD" <6AA4FD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Sun, 29 Nov 2020 22:00:15 +0000
Message-ID: <71283.c735464827@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-735464827
X-GitHub-Login: 6AA4FD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great @6AA4FD! I saw it's relatively extensive and wonder whether there would be a way to PR this into nixpkgs?

Probably. @gnidorah do you think there is a way to merge my module (the jack portion) with the regular service without turning the module into spaghetti code?

In the meantime, I added a module output to my flake, so anyone can (hopefully) import it and use it as is.
