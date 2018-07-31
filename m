From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Tue, 31 Jul 2018 06:23:35 +0000
Message-ID: <44217.c409108791@nixpkgs.nixlore.dev>
In-Reply-To: <44217@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#issuecomment-409108791
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the documentation totally didn't build correctly because it tried to get the Docbook DTDs from the internet since neither of us had pulled in `docbook_xml_dtd_43` so it could use a local catalog instead.

And then once I fixed that, there was a locale problem in the Meson driver for gtkdoc.

Blech. But I can read the generated HTML documentation now, which is nice because the online copy is several major releases old.
