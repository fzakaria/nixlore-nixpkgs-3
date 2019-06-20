From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rednotebook: 2.8 -> 2.10
Date: Thu, 20 Jun 2019 21:48:59 +0000
Message-ID: <58869.c504212481@nixpkgs.nixlore.dev>
In-Reply-To: <58869@nixpkgs.nixlore.dev>
References: <58869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58869#issuecomment-504212481
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is out of date https://github.com/jendrikseipp/rednotebook/releases/tag/v2.11.1.

The issue at runtime can probably be fixed by disabling `strictDeps` https://github.com/NixOS/nixpkgs/issues/56943
