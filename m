From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils: use shared libs
Date: Wed, 05 Sep 2018 11:48:47 +0000
Message-ID: <46056.c418701791@nixpkgs.nixlore.dev>
In-Reply-To: <46056@nixpkgs.nixlore.dev>
References: <46056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46056#issuecomment-418701791
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> +  reuseLibs = enableShared && withAllTargets;

May I ask for a comment explaining what and why?
