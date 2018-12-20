From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: correct sysconfdir
Date: Thu, 20 Dec 2018 22:22:51 +0000
Message-ID: <52592.c449154593@nixpkgs.nixlore.dev>
In-Reply-To: <52592@nixpkgs.nixlore.dev>
References: <52592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52592#issuecomment-449154593
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't sysconfdir be /etc? Otherwise your configuration is read only.
