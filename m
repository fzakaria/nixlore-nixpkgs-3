From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium versions that match `puppeteer` release versions.
Date: Thu, 11 Mar 2021 20:28:07 +0000
Message-ID: <71179.c797027029@nixpkgs.nixlore.dev>
In-Reply-To: <71179@nixpkgs.nixlore.dev>
References: <71179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71179#issuecomment-797027029
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryneeverett As of mermaid-cli v0.3.0, `mermaid-cli` has been merged into `mermaid` core. Nixpkgs should replace `nodePackages.mermaid` with `nodePackages.mermaid-cli`. I don't know if its usage of puppeteer has changed, but it's possible.
