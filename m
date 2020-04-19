From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Sun, 19 Apr 2020 20:01:46 +0000
Message-ID: <85567.c616216171@nixpkgs.nixlore.dev>
In-Reply-To: <85567@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#issuecomment-616216171
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `MemoryDenyWriteExecute = true;` nginx not worked, time-out open test page.
