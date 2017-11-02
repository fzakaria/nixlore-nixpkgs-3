From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ACME: default to Let's Encrypt's staging CA.
Date: Thu, 02 Nov 2017 11:17:59 +0000
Message-ID: <31122.c341391027@nixpkgs.nixlore.dev>
In-Reply-To: <31122@nixpkgs.nixlore.dev>
References: <31122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31122#issuecomment-341391027
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The staging CA is a CA that is not in browsers, for debugging purposes.

The motivation for this change is that I hit the limit of Let's Encrypt certificate requests after NixOps crashed my GCE instances five times over three consecutive days, screwing my SSH access every single time. Now I have to wait four more days before I can ask for a certificate again.
