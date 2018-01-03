From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Wed, 03 Jan 2018 11:17:28 +0000
Message-ID: <33371.c354988864@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-354988864
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `org.freedesktop.Bustle`, I see:

```
flatpak run: Can't get document portal: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Documents was not provided by any .service files
/lib/libc.so.6: version `GLIBC_2.25' not found (required by /nix/store/5pbbfiwq7lvg6jq8iplfj9gw3jp35g9a-gnutls-3.6.1/lib/libgnutls.so.30)
Failed to load module: /nix/store/cahyfwfc2hznx61sqz2j7p0a6f07n3aw-glib-networking-2.54.1/lib/gio/modules/libgiognutls.so
```
