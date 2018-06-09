From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: init at 0.4.0
Date: Sat, 09 Jun 2018 07:27:11 +0000
Message-ID: <41726.c395947532@nixpkgs.nixlore.dev>
In-Reply-To: <41726@nixpkgs.nixlore.dev>
References: <41726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41726#issuecomment-395947532
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats not correct. The package you mentioned has the name `rust-dwm-status`, mine is simply called `dwm-status` and it is already published at crates.io: https://crates.io/crates/dwm-status

The difference to `rust-dwm-status` is, that my package is more efficient because it listens for dbus signals or file changes and it is more configurable, so that you can use different ordering of elements in the status bar. I'm planning to add more configuration options if I have the time or anyone shows interest in my package.
