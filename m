From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Major update of various JetBrains IDEs
Date: Sun, 08 Apr 2018 11:59:43 +0000
Message-ID: <38229.c379544732@nixpkgs.nixlore.dev>
In-Reply-To: <38229@nixpkgs.nixlore.dev>
References: <38229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38229#issuecomment-379544732
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... using something like overlays to get latest IntelliJ idea on stable NixOS is not fun (I've tried it, and eventually decided that it's just easier for me personally to send a PR to NixOS once in a while :-) ). Using older IntelliJ is not fun either, because the ides themselves get a ton of updates in major versions, and because authors of third-party plugins often support only the latest release.
