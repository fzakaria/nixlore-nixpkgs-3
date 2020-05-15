From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport to 19.09: python: pytz: 2019.1 -> 2019.3
Date: Fri, 15 May 2020 01:38:59 +0000
Message-ID: <87767.c628975228@nixpkgs.nixlore.dev>
In-Reply-To: <87767@nixpkgs.nixlore.dev>
References: <87767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87767#issuecomment-628975228
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes a fairly large rebuild, hence why it was originally targeted against ``staging``. Why do you need this particular package? It's not a security fix. Can you override it just for a particular package?
