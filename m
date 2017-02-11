From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creduce: init at 2.6.0
Date: Sat, 11 Feb 2017 21:21:02 +0000
Message-ID: <22680.c279176587@nixpkgs.nixlore.dev>
In-Reply-To: <22680@nixpkgs.nixlore.dev>
References: <22680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22680#issuecomment-279176587
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The travis output indicates that the darwin build is quite broken, it fails to resolve e.g., `#include <string>`
