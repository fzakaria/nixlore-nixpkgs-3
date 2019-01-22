From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: switch to libsecret and use it by default
Date: Tue, 22 Jan 2019 20:27:25 +0000
Message-ID: <51044.c456550831@nixpkgs.nixlore.dev>
In-Reply-To: <51044@nixpkgs.nixlore.dev>
References: <51044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51044#issuecomment-456550831
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@M-Gregoire I'm getting the same `You have been logged out ...` prompts and `nextcloud-client` crashes as soon as I login (see https://github.com/nextcloud/desktop/issues/1007#issuecomment-456538912). Were you able to make it work?

@Ma27 Is there any chance to override `libsecret` with `libgnome-keyring` now? `nextcloud-client` 2.5.1 has been working on the 18.09 channel (a21dad5e57efc1d241350b6def32adab51adda0b), but either this change (f10f54b9c474317b5e3a5e7669e8af167894a07b) or the one after (ead68995fa007a9f1f50db21834257f036f933da) must have broken it.
