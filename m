From: "michelk" <michelk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] qgis: update to 2.8.0
Date: Fri, 24 Apr 2015 09:19:10 +0000
Message-ID: <6535.c95866229@nixpkgs.nixlore.dev>
In-Reply-To: <6535@nixpkgs.nixlore.dev>
References: <6535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6535#issuecomment-95866229
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curiously the libpng error has vanished.  So everything's works fine, except of the processing plugin which depends on the python bindings for qscintilla. But I think this could be merged for now.
