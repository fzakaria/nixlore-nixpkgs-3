From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed wrapper to include a path to sqlite3 python bindings.
Date: Thu, 12 Dec 2013 14:10:33 +0000
Message-ID: <1359.c30424524@nixpkgs.nixlore.dev>
In-Reply-To: <1359@nixpkgs.nixlore.dev>
References: <1359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1359#issuecomment-30424524
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonFull` is a better solution (if it works), since that will give xbmc full-blown python available for plugins (that might use any of the python modules expected to be part of python)
