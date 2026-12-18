From: "friedrich" <friedrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update hans to version 2.0.0 and harden the module
Date: Fri, 18 Dec 2026 00:53:20 +0000
Message-ID: <602901.rc4971402282@nixpkgs.nixlore.dev>
In-Reply-To: <602901.rc4964651301@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.rc4964651301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4971402282
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218005320.KGZsVqRu2VURRGp8LvH7__Qg1IvxRNrP14wWNSNL7dI@z>

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -19,6 +19,11 @@
>    It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
>    See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
> 
> +- `hans` has been updated from 1.1 to 2.0.0, a rewrite in Rust that stays compatible with 1.1 clients and servers.
> +  A passphrase is now required, and it is no longer accepted with `-p`; use `--passphrase-file` or the `HANS_PASSPHRASE` environment variable.

I trimmed the release notes down to the essentials, referring to the changelog for details.
