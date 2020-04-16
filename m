From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glimpse: init at 0.1.2
Date: Thu, 16 Apr 2020 09:58:45 +0000
Message-ID: <81563.c614545914@nixpkgs.nixlore.dev>
In-Reply-To: <81563@nixpkgs.nixlore.dev>
References: <81563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81563#issuecomment-614545914
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i've decided to duplicate the derivation because while glimpse doesn't change much from its upstream at the moment, the plan is for it to evolve into an entirely separate project.

Hmm, this doesn't seem quite right - from the FAQ:

```
Is forking the project a duplication of effort?
No, because we are focusing specifically on the user experience and marketing, not on the underlying functionality of the software itself.
That is why we intend to periodically rebase on tagged versions of the GNU Image Manipulation Program, and then port our changes to it each time.
```

>  it would be difficult to maintain if we packaged it as an override.

This may still be true though.
