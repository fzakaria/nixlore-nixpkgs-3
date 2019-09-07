From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] upower: 0.99.10 -> 0.99.11
Date: Sat, 07 Sep 2019 20:06:41 +0000
Message-ID: <68037.c529143020@nixpkgs.nixlore.dev>
In-Reply-To: <68037@nixpkgs.nixlore.dev>
References: <68037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68037#issuecomment-529143020
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you move the following to `nativeBuildInputs`:

    intltool
    libxslt
    docbook_xsl
    gobject-introspection

and replace `intltool` by `gettext` as suggested in the news?
