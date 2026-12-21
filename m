From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.docling-slim: 2.145.0 -> 2.159.1
Date: Mon, 21 Dec 2026 22:16:50 +0000
Message-ID: <605155.rc5008731778@nixpkgs.nixlore.dev>
In-Reply-To: <605155.patch.36660c64653f@nixpkgs.nixlore.dev>
References: <605155@nixpkgs.nixlore.dev> <605155.patch.36660c64653f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605155#discussion_r5008731778
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221221650.QaPq_j7g2NPZaw6UaJZmIM_o7u3c9mLmRoW7SXqFI0c@z>

> diff --git a/pkgs/development/python-modules/doclang/default.nix b/pkgs/development/python-modules/doclang/default.nix
> @@ -51,10 +51,29 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    "test_cli_migrate_writes_output_file"
> +    "test_cli_validate_reports_archive_errors"
> +    "test_documentation_xml_snippets_are_valid"
> +    "test_validate_valid_document"
> +  ];
> +
> +  disabledTestPaths = [
> +    "tests/test_migration.py"

Same reason as above?
