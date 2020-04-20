From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] pythonPackages.{namedlist, ludios_wpull}: mark broken only on Python 3.8
Date: Mon, 20 Apr 2020 20:41:41 +0000
Message-ID: <85533.r396796379@nixpkgs.nixlore.dev>
In-Reply-To: <85533@nixpkgs.nixlore.dev>
References: <85533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85533#pullrequestreview-396796379
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you use `disabled = isPy38`?
