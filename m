From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 06 Apr 2020 15:24:21 +0000
Message-ID: <82920.c609862275@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-609862275
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically, authentication is handled by Prosody. As I understand it, a Jitsi call is based on an XMPP MUC (multi-user-conference) inside the main Prosody host. With the setup above, guests can join an existing MUC without a password, but cannot create new ones.

It would also be possible (but a bunch more complicated) to configure Prosody to talk to, say, LDAP.
