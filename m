From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS: PPD version is not compatible with Gutenprint
Date: Sun, 20 Aug 2017 00:20:35 +0000
Message-ID: <28273.c323555364@nixpkgs.nixlore.dev>
In-Reply-To: <28273@nixpkgs.nixlore.dev>
References: <28273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28273#issuecomment-323555364
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Thanks, I wasn't aware of this and it seems like I missed the note in the description... (or I haven't looked at it since d37729f4b8978af3ed2776cf706884f116997fb5)

Imho automatically detecting a `gutenprint` derivation in the drivers list is a good idea (assuming there isn't any real reason why one would not want auto-updating of the PPD files).
