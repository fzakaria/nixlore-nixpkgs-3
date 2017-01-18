From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please include `vi` in minimal install image.
Date: Wed, 18 Jan 2017 14:23:31 +0000
Message-ID: <20013.c273487590@nixpkgs.nixlore.dev>
In-Reply-To: <20013@nixpkgs.nixlore.dev>
References: <20013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20013#issuecomment-273487590
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I today downloaded the minimal iso image and it contained vim actually. Was it recently added?

@Mic92 You're right, seems like it has already been added on the 28.12.2016 by the following commit: e0078b2cb536c3af0f820d484f46dc9b83547678 (0ae95d808eafbf817a15744dd335941885496928 and cherry-picked to nixpkgs-channels).

Edit: And the `vim` derivation takes up ~29 MiB in the store so reducing that to ~630 Kb would probably make sense.
