From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building wine now requires a custom gcc build
Date: Wed, 15 Jun 2016 01:12:21 +0000
Message-ID: <16235.c226062318@nixpkgs.nixlore.dev>
In-Reply-To: <16235@nixpkgs.nixlore.dev>
References: <16235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16235#issuecomment-226062318
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt that it could be replaced like this. WineWOW deals with multilib, so its compiler probably needs to aswell. I think the reason for hydra exclusion is size concerns.
