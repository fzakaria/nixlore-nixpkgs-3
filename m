From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openldap: 2.4.44 -> 2.4.45 ; minikube: 0.19.1 -> 0.20.0
Date: Fri, 23 Jun 2017 08:15:33 +0000
Message-ID: <26766.c310602737@nixpkgs.nixlore.dev>
In-Reply-To: <26766@nixpkgs.nixlore.dev>
References: <26766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26766#issuecomment-310602737
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ModuleNotFoundError: No module named 'dogpile.cache'

You need this commit: 03a6297b6c
