From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cjdns can't create keys in /etc
Date: Thu, 09 Feb 2017 14:44:38 +0000
Message-ID: <21038.c278661605@nixpkgs.nixlore.dev>
In-Reply-To: <21038@nixpkgs.nixlore.dev>
References: <21038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21038#issuecomment-278661605
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed by a0338afe5faa9f9e403e2caa52e4a8b60c272be9. A better fix is at https://github.com/joachifm/nixpkgs/tree/cjdns-init-keys but is not very well tested.
