From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipenv: add back wrapper
Date: Wed, 23 Oct 2019 09:26:51 +0000
Message-ID: <71778.c545354951@nixpkgs.nixlore.dev>
In-Reply-To: <71778@nixpkgs.nixlore.dev>
References: <71778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71778#issuecomment-545354951
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this and now we get `ModuleNotFoundError: No module named 'pip._internal.main'` error again (related to #71178). But it does fix the missing `virtualenv` in #71771
