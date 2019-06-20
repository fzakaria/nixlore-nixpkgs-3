From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install Calico on Kubernetes
Date: Thu, 20 Jun 2019 17:04:52 +0000
Message-ID: <53601.c504105840@nixpkgs.nixlore.dev>
In-Reply-To: <53601@nixpkgs.nixlore.dev>
References: <53601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53601#issuecomment-504105840
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice workaround! Just tried it and seems to work. The best solution is packaging, but maybe it would also be nice if there was a "use external CNI" option to do this automatically.
