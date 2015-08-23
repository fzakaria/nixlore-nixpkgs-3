From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mycli: init at 1.3.0
Date: Sun, 23 Aug 2015 08:47:38 +0000
Message-ID: <9226.c133805093@nixpkgs.nixlore.dev>
In-Reply-To: <9226@nixpkgs.nixlore.dev>
References: <9226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9226#issuecomment-133805093
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A recent commit upgraded `prompt_toolkit` to `0.47`, breaking this PR, so I added `prompt_toolkit0_45`.

Tested & working for me on my laptop.
