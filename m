From: "f4814" <f4814@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] razergenie: init at 0.8.1
Date: Tue, 02 Jun 2020 12:43:16 +0000
Message-ID: <84812.c637517002@nixpkgs.nixlore.dev>
In-Reply-To: <84812@nixpkgs.nixlore.dev>
References: <84812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84812#issuecomment-637517002
X-GitHub-Login: f4814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. You need to enable the Openrazer daemon (which provides the API razergenie uses). So if `hardware.openrazer.enable` is not set (assuming you are using nixos) this is entirely expected.
