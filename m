From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Introducing services.acme.email encourages setups which potentially leak security information
Date: Sun, 19 Apr 2020 09:35:41 +0000
Message-ID: <85534.c616087039@nixpkgs.nixlore.dev>
In-Reply-To: <85534@nixpkgs.nixlore.dev>
References: <85534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85534#issuecomment-616087039
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is much of a nixpkgs problem TBH - Configuring an email and asking to accept the TOS, has been required by Letsencrypt for some time by almost all clients, we are now consistent with that too.

If users configure an email adress that they don't control, that's not really something we can detect or prevent. The description

> Contact email address for the CA to be able to reach you

Is already quite how this email address is likely to be used.

I (really) hope you can do any sort of actions (revocations, renewals) by just acessing the underlying mailbox.
