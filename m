From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: Support SMTP without pw in the store
Date: Fri, 13 Dec 2019 21:05:54 +0000
Message-ID: <64741.c565608382@nixpkgs.nixlore.dev>
In-Reply-To: <64741@nixpkgs.nixlore.dev>
References: <64741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64741#issuecomment-565608382
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ I'm a bit surprised that it is possible to supply an SMTP password for the mailer, but no other required configs like the actual SMTP server to use or the username.
Are folks expected to configure this via `services.gitea.extraConfig` or what's the idea here?
