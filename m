From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Wed, 30 Jan 2019 16:58:00 +0000
Message-ID: <52580.c459022111@nixpkgs.nixlore.dev>
In-Reply-To: <52580@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#issuecomment-459022111
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually you can't override it because its dependents already have `aiohttp` in their `propagatedBuildInputs` and we simply can't have that ever because it will conflict.
