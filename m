From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchs3: allow to name the derivation output
Date: Wed, 02 May 2018 13:19:22 +0000
Message-ID: <39823.c385974757@nixpkgs.nixlore.dev>
In-Reply-To: <39823@nixpkgs.nixlore.dev>
References: <39823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39823#issuecomment-385974757
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about `impureEnvVars` or how it works but it sounds like a good idea to avoid storing credentials in .drvs.
