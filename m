From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of grub timeout
Date: Thu, 18 Feb 2016 12:00:46 +0000
Message-ID: <2776.c185683239@nixpkgs.nixlore.dev>
In-Reply-To: <2776@nixpkgs.nixlore.dev>
References: <2776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2776#issuecomment-185683239
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm :-1: for this but let me explain it why:
- biggest impact on the product's UX have the defaults, and we need to be very careful what we choose to select. while we should follow the rule of `implicit is better then explicit` we also need to account that too much of implicitness (if that is even a word) makes things harder to change, thus makes them harder to use in products like NixOS where want others to change/configure things.
- expecting users to read the documentation is a very good sign that your UX sucks. eg. would you read the guide how to use bus/metro system in Berlin or would you like to be guided and explore how to use as you're using it?
- please please please open a PR with making grub configurable in the way you describe while still preserving current default. you can mention me in the PR and i would love to merge that.

i'm closing this issue since it is quite some time since it has been open and i just suggested a way forward. thank you all.
