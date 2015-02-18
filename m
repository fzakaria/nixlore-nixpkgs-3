From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular's PDF rendering is awful
Date: Wed, 18 Feb 2015 20:10:27 +0000
Message-ID: <6366.c74938294@nixpkgs.nixlore.dev>
In-Reply-To: <6366@nixpkgs.nixlore.dev>
References: <6366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6366#issuecomment-74938294
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I just tested it and somehow Okular doesn't find Poppler if you don't include `poppler-glib`. Not sure what's going on there. Let's keep that dependency in there for now; I'd rather that than risk breaking anything.
