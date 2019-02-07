From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ninja: make reproducible
Date: Thu, 07 Feb 2019 22:44:59 +0000
Message-ID: <55421.c461623918@nixpkgs.nixlore.dev>
In-Reply-To: <55421@nixpkgs.nixlore.dev>
References: <55421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55421#issuecomment-461623918
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not a nice idea, for one it doesn't produce _good_ IDs. Secondly, this is only fixing a bug in ninja's own docs generation. For our own docs, I think it is preferable to have the unstable IDs to push us to making actually decent IDs.
