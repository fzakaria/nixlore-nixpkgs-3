From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Zotero 5 standalone client
Date: Thu, 23 Nov 2017 09:44:56 +0000
Message-ID: <31479.c346570948@nixpkgs.nixlore.dev>
In-Reply-To: <31479@nixpkgs.nixlore.dev>
References: <31479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31479#issuecomment-346570948
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think so. But I don't know how to let it forget about my old profile.

The bin is the right one: ls -lah $(which zotero) -> /nix/store/sp6ixxhsly25jaycwcx5rxfy4af5ykbh-zotero-5.0.25/bin/zotero

Renamed the the library dir (inside firefox) and rename ~/.zotero.

> /nix/store/07q5ay5psyi96lidy3i58lprc0s3mi6p-firefox-unwrapped-51.0.1/lib/firefox-51.0.1/firefox: relocation error: /usr/lib/libc.so.6: symbol __tunable_get_val, version GLIBC_PRIVATE not defined in file ld-linux-x86-64.so.2 with link time reference

I don't even know why it is calling firefox 51.

However, extensions get installed correctly (tried with https://github.com/retorquere/zotero-better-bibtex) (got installed under ~/.zotero/zotero/profile.dir/extensions/extension.xpi)
