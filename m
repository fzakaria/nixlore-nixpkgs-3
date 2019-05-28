From: "jabranham" <jabranham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add options for declarative device/folder config
Date: Tue, 28 May 2019 13:26:53 +0000
Message-ID: <59985.c496515776@nixpkgs.nixlore.dev>
In-Reply-To: <59985@nixpkgs.nixlore.dev>
References: <59985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59985#issuecomment-496515776
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A recent syncthing change (I'm assuming this one) made it so that config changes made in the web interface (e.g. adding a device) don't persist across reboots. Is that intended behavior now that declarative config is possible, or should I open an issue?
