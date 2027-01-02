From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.buildComposerProject2: fix strict validation and show why it failed
Date: Sat, 02 Jan 2027 14:48:16 +0000
Message-ID: <610641.c8309420129@nixpkgs.nixlore.dev>
In-Reply-To: <610641@nixpkgs.nixlore.dev>
References: <610641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610641#issuecomment-8309420129
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`13a455c`](https://github.com/Defelo/nixpkgs-review-gha/commit/13a455c5d5b9f4dca3a5365f74a49aebaf5c7e49))

Command: `nixpkgs-review pr 610641`
Commit: [`4756eb0fb32cee0a017e05cc115a430a62c2faea`](https://github.com/NixOS/nixpkgs/commit/4756eb0fb32cee0a017e05cc115a430a62c2faea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4756eb0fb32cee0a017e05cc115a430a62c2faea..pull/610641/head))
Merge: [`83b3b1e7c79e095753ad4807cd86d2c911b360df`](https://github.com/NixOS/nixpkgs/commit/83b3b1e7c79e095753ad4807cd86d2c911b360df)

Triggered by @patka-123 (69802930)
Logs: https://github.com/patka-123/nixpkgs-review-gha/actions/runs/53310641105/attempts/1

---
### `x86_64-linux`
:white_check_mark: 103 packages built:

- adminer
- bookstack
- civicrm
- composer-require-checker
- cv
- davis
- deployer
- drupal
- agorakit
- filesender
- baikal
- engelsystem
- flarum_1
- flarum_2
- grocy
- firefly-iii-data-importer
- kimai
- laravel
- firefly-iii
- loops-server
- invoiceplane
- n98-magerun2
- paratest
- part-db
- pdepend
- pelican-panel
- pest
- phel
- php83Packages.box
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.psalm
- php84Packages.box
- php84Packages.castor
- php84Packages.composer
- php84Packages.composer-local-repo-plugin
- php84Packages.cyclonedx-php-composer
- php84Packages.grumphp
- php84Packages.phan
- movim
- php84Packages.phive
- php84Packages.php-codesniffer
- php84Packages.php-cs-fixer
- php84Packages.php-parallel-lint
- php84Packages.phpinsights
- php84Packages.phpmd
- php84Packages.psalm
- phpPackages.box (php85Packages.box)
- phpPackages.castor (php85Packages.castor)
- phpPackages.composer (php85Packages.composer)
- phpPackages.composer-local-repo-plugin (php85Packages.composer-local-repo-plugin)
- phpPackages.cyclonedx-php-composer (php85Packages.cyclonedx-php-composer)
- phpPackages.grumphp (php85Packages.grumphp)
- phpPackages.phan (php85Packages.phan)
- php84Packages.phing
- phpPackages.phive (php85Packages.phive)
- phpPackages.php-codesniffer (php85Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php85Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php85Packages.php-parallel-lint)
- phpPackages.phpinsights (php85Packages.phpinsights)
- phpPackages.phpmd (php85Packages.phpmd)
- phpPackages.psalm (php85Packages.psalm)
- php86Packages.box
- php86Packages.castor
- php86Packages.composer
- php86Packages.composer-local-repo-plugin
- php86Packages.cyclonedx-php-composer
- php86Packages.grumphp
- php86Packages.phan
- phpPackages.phing (php85Packages.phing)
- php86Packages.phive
- php86Packages.php-codesniffer
- php86Packages.php-cs-fixer
- php86Packages.php-parallel-lint
- php86Packages.phpinsights
- php86Packages.phpmd
- php86Packages.psalm
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- roave-backward-compatibility-check
- php86Packages.phing
- sculpin
- speedtest-tracker
- strichliste
- terminus
- snipe-it
- vimPlugins.phpactor
- librenms

---
### `aarch64-linux`
:white_check_mark: 103 packages built:

- adminer
- bookstack
- civicrm
- composer-require-checker
- baikal
- davis
- deployer
- drupal
- cv
- filesender
- agorakit
- engelsystem
- flarum_1
- flarum_2
- grocy
- firefly-iii-data-importer
- firefly-iii
- laravel
- invoiceplane
- loops-server
- kimai
- n98-magerun2
- paratest
- part-db
- pdepend
- pelican-panel
- pest
- phel
- movim
- php83Packages.composer
- php83Packages.box
- php83Packages.cyclonedx-php-composer
- php83Packages.grumphp
- php83Packages.composer-local-repo-plugin
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.psalm
- php83Packages.phan
- php84Packages.box
- php84Packages.composer
- php84Packages.composer-local-repo-plugin
- php84Packages.cyclonedx-php-composer
- php84Packages.grumphp
- php84Packages.phan
- php84Packages.phing
- php84Packages.phive
- php84Packages.php-codesniffer
- php84Packages.php-cs-fixer
- php84Packages.php-parallel-lint
- php84Packages.phpinsights
- php84Packages.phpmd
- php84Packages.psalm
- phpPackages.box (php85Packages.box)
- php84Packages.castor
- phpPackages.composer (php85Packages.composer)
- phpPackages.composer-local-repo-plugin (php85Packages.composer-local-repo-plugin)
- phpPackages.cyclonedx-php-composer (php85Packages.cyclonedx-php-composer)
- phpPackages.grumphp (php85Packages.grumphp)
- phpPackages.phan (php85Packages.phan)
- phpPackages.phing (php85Packages.phing)
- phpPackages.phive (php85Packages.phive)
- phpPackages.php-codesniffer (php85Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php85Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php85Packages.php-parallel-lint)
- phpPackages.castor (php85Packages.castor)
- librenms
- phpPackages.psalm (php85Packages.psalm)
- php86Packages.box
- php86Packages.castor
- php86Packages.composer
- php86Packages.composer-local-repo-plugin
- phpPackages.phpmd (php85Packages.phpmd)
- php86Packages.cyclonedx-php-composer
- phpPackages.phpinsights (php85Packages.phpinsights)
- php86Packages.grumphp
- php86Packages.phing
- php86Packages.php-codesniffer
- php86Packages.php-cs-fixer
- php86Packages.php-parallel-lint
- php86Packages.phpinsights
- php86Packages.phpmd
- php86Packages.phive
- php86Packages.psalm
- phpdocumentor
- phpunit
- php86Packages.phan
- postfixadmin
- pretty-php
- psysh
- roave-backward-compatibility-check
- sculpin
- snipe-it
- speedtest-tracker
- phpactor
- terminus
- pixelfed
- strichliste
- vimPlugins.phpactor
