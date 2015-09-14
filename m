From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of bundled dependencies in libreoffice
Date: Mon, 14 Sep 2015 10:57:18 +0000
Message-ID: <9841.c140038046@nixpkgs.nixlore.dev>
In-Reply-To: <9841@nixpkgs.nixlore.dev>
References: <9841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9841#issuecomment-140038046
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've updated the description, I agree closure size should also be accounted for. The hardest part will be figuring out what build dependencies for libreoffice won't be needed anymore (which was my primary goal)
