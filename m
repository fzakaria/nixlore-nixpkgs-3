From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sata: support SATA drive timeouts
Date: Wed, 27 Dec 2017 10:35:55 +0000
Message-ID: <33095.c354093423@nixpkgs.nixlore.dev>
In-Reply-To: <33095@nixpkgs.nixlore.dev>
References: <33095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33095#issuecomment-354093423
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't there many more settings like these that can be configured for a drive (e.g. hdparm)? I'm not sure it belongs in the services.smartd namespace. To me that namespace is for monitoring ("read only").
