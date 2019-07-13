From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.03] gnupg: change default keyserver to non-SKS
Date: Sat, 13 Jul 2019 14:37:40 +0000
Message-ID: <63964.c511126893@nixpkgs.nixlore.dev>
In-Reply-To: <63964@nixpkgs.nixlore.dev>
References: <63964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63964#issuecomment-511126893
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat The change in e8e1eec is basically `import-clean` + `self-sigs-only`, which in some way is pretty rough for backwards-compatibility too (options :rocket: plus :tada: listed in my post above). Now, it's the choice upstream decided was best for their stable line, so… meh.
