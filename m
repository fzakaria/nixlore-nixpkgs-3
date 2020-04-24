From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: fix dconf db installation
Date: Fri, 24 Apr 2020 22:23:55 +0000
Message-ID: <85892.c619263786@nixpkgs.nixlore.dev>
In-Reply-To: <85892@nixpkgs.nixlore.dev>
References: <85892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85892#issuecomment-619263786
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed an issue with the tests that introduced an eval issue https://github.com/NixOS/nixpkgs/pull/85970#issue-408791040. Reverted for now.
