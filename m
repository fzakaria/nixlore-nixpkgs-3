From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow the user to set Transmission's home, download, incomplete and settings dirs
Date: Wed, 30 Sep 2015 09:37:38 +0000
Message-ID: <10144.c144339189@nixpkgs.nixlore.dev>
In-Reply-To: <10144@nixpkgs.nixlore.dev>
References: <10144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10144#issuecomment-144339189
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I didn't catch that. Would you mind creating a new PR that takes the values from `services.transmission.settings` instead of hardcoding (without creating new options)?
