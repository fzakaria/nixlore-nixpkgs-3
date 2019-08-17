From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pythonPackages.vcard: init at 0.13.0
Date: Sat, 17 Aug 2019 07:45:46 +0000
Message-ID: <66738.r276228049@nixpkgs.nixlore.dev>
In-Reply-To: <66738@nixpkgs.nixlore.dev>
References: <66738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66738#pullrequestreview-276228049
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If it is used as a library the expresssion needs to be moved under `python-modules/`. In that case also explicitly list all dependencies as arguments, instead of passing in `python3Packages`. Currently you are mixing both the package set and dependencies and that should especially be avoided.

Aside from that it looks good.
