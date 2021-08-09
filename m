From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user-units can't be easily enabled/disabled per user
Date: Mon, 09 Aug 2021 21:48:25 +0000
Message-ID: <21460.c895573374@nixpkgs.nixlore.dev>
In-Reply-To: <21460@nixpkgs.nixlore.dev>
References: <21460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21460#issuecomment-895573374
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This caused some confusion here since pipewire is launching on the root user, even though it won't get access to a dbus instance and therefore do nothing: https://discourse.nixos.org/t/cannot-get-sound-to-work-at-all-please-help/14453
