From: "lietu" <lietu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename virtualisation.* namespace into virtualization.*
Date: Mon, 07 Jun 2021 12:00:31 +0000
Message-ID: <10723.c855865043@nixpkgs.nixlore.dev>
In-Reply-To: <10723@nixpkgs.nixlore.dev>
References: <10723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10723#issuecomment-855865043
X-GitHub-Login: lietu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would expect colour: blue to be chosen because the concept of "alias" would have a special privilege where it literally means the same thing, not just let color = colour. It would also prevent color being used for one thing and colour being used for something different.

Exactly, that's what you should expect and it's what I meant. It would be confusing because they are not the same keys, and software seems them as two distinctive keys. Without `colour` defined you can just say it's wrong.
