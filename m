From: "phdoerfler" <phdoerfler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Wrapped ${mailbox.name} in "s to allow for space in mailbox names.
Date: Tue, 06 Feb 2018 01:15:21 +0000
Message-ID: <34629.c363277106@nixpkgs.nixlore.dev>
In-Reply-To: <34629@nixpkgs.nixlore.dev>
References: <34629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34629#issuecomment-363277106
X-GitHub-Login: phdoerfler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Turns out dovecot does not specify how to escape these. Escaping via `\"` does not work. The documentation only states (AFAIK):

> The mailbox section name specifies the mailbox name. If it has spaces, you can put it in "quotes".

From https://wiki.dovecot.org/MailboxSettings.
