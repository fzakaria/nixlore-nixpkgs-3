From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icedtea_web: 1.7.1 -> 1.8.3 (fixes CVE-2019-10185, CVE-2019-10181, CVE-2019-10182)
Date: Sat, 10 Aug 2019 13:17:17 +0000
Message-ID: <66422.r273425238@nixpkgs.nixlore.dev>
In-Reply-To: <66422@nixpkgs.nixlore.dev>
References: <66422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66422#pullrequestreview-273425238
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can we install the desktop items in `postInstall` ?
* https://github.com/AdoptOpenJDK/IcedTea-Web/search?l=desktop&q=desktop

there might be other things too.

Also we should update the homepage.

---

I'm noticing there's attributes like `adoptopenjdk-jre-bin`. Perhaps we shouldn't touch this `icedtea_web` expression and add an `adoptopenjdk-icedtea-web`?
