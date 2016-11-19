From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium does not start with grsec
Date: Sat, 19 Nov 2016 12:23:07 +0000
Message-ID: <20540.c261710896@nixpkgs.nixlore.dev>
In-Reply-To: <20540@nixpkgs.nixlore.dev>
References: <20540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20540#issuecomment-261710896
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The suid helper in the store doesn't work. See https://nixos.org/nixos/manual/index.html#sec-grsec-issues
