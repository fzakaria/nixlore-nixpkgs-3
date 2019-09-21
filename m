From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sat, 21 Sep 2019 10:55:19 +0000
Message-ID: <69175.c533788469@nixpkgs.nixlore.dev>
In-Reply-To: <69175@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#issuecomment-533788469
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably you want to run this as a `systemd` service. Modify the Makefile to get rid of that line and then add the capabilities to the `systemd` service in a NixOS module.
