From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renewals fail due to DNS being unavailable during switch
Date: Wed, 22 Apr 2020 21:57:10 +0000
Message-ID: <85794.c618061901@nixpkgs.nixlore.dev>
In-Reply-To: <85794@nixpkgs.nixlore.dev>
References: <85794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85794#issuecomment-618061901
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per discussion, this isn't a regression, but so far we don't ship the dbus-activated units that systemd ships, causing resolved to not auto-activate. We'll create a follow-up issue to enable it on unstable.
