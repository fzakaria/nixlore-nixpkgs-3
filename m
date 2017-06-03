From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Datadog: package update + module refactoring
Date: Sat, 03 Jun 2017 12:31:25 +0000
Message-ID: <26350.c305972264@nixpkgs.nixlore.dev>
In-Reply-To: <26350@nixpkgs.nixlore.dev>
References: <26350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26350#issuecomment-305972264
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another comment: actually JMX is used on one of our 5.13.2 boxes and it seems to Just Work™ so should be good on that front too. I have not configured it explicitly there (must have got triggered by some other integration) so FWIW the JMX service might be useless now too, just like `datadogd` one was. They now use Python's `supervisor` thing to manage that sort of stuff.
