From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Partial autogeneration of AppArmor profiles?
Date: Tue, 16 Aug 2016 22:02:12 +0000
Message-ID: <11610.c240253676@nixpkgs.nixlore.dev>
In-Reply-To: <11610@nixpkgs.nixlore.dev>
References: <11610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11610#issuecomment-240253676
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, apparmor is basically just cruft that does very little for us. If we decide not to improve how we deal with apparmor profiles, we might as well disable it outright, IMO. This course of action is supported by the lack of interest in apparmor overall.
