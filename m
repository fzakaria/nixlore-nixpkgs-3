From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kraft-invoicing: init at 2.1.0
Date: Mon, 01 Jun 2026 01:41:11 +0000
Message-ID: <492567.c4588942348@nixpkgs.nixlore.dev>
In-Reply-To: <492567@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567#issuecomment-4588942348
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260601014111.QBiUatqwJeLD6GgeKAeUWvqymt7zHnabpYcJGtG36r8@z>

```
- Attribute `pkgs.kraft-invoicing` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/by-name/kr/kraft-invoicing/package.nix.
 (NPV-164)
- Attribute `pkgs.kraft-invoicing` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/by-name/kr/kraft-invoicing/package.nix.
 (NPV-166)
This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
```
