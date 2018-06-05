From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add an additional dependency for home-assistant
Date: Tue, 05 Jun 2018 07:57:18 +0000
Message-ID: <41328.c394617286@nixpkgs.nixlore.dev>
In-Reply-To: <41328@nixpkgs.nixlore.dev>
References: <41328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41328#issuecomment-394617286
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's loaded by https://github.com/home-assistant/home-assistant/blob/0.69.1/homeassistant/config_entries.py, so let's just add this as a dependency for Home Assistant directly. That's what I did in 47a08c1.
