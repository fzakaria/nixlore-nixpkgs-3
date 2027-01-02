From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.buildComposerProject2: speed up builds
Date: Sat, 02 Jan 2027 12:21:03 +0000
Message-ID: <610522.c8306693753@nixpkgs.nixlore.dev>
In-Reply-To: <610522@nixpkgs.nixlore.dev>
References: <610522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610522#issuecomment-8306693753
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`13a455c`](https://github.com/Defelo/nixpkgs-review-gha/commit/13a455c5d5b9f4dca3a5365f74a49aebaf5c7e49))

Command: `nixpkgs-review pr 610522`
Commit: [`42ea9110d23d74570257b25e769034d6b4505f0c`](https://github.com/NixOS/nixpkgs/commit/42ea9110d23d74570257b25e769034d6b4505f0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42ea9110d23d74570257b25e769034d6b4505f0c..pull/610522/head))
Merge: [`4d5ca815920d52ab9145bf4d42a93176dcb9b067`](https://github.com/NixOS/nixpkgs/commit/4d5ca815920d52ab9145bf4d42a93176dcb9b067)

Triggered by @patka-123 (69802930)
Logs: https://github.com/patka-123/nixpkgs-review-gha/actions/runs/53295065338/attempts/1

---
### `x86_64-linux`
:white_check_mark: 103 packages built:

- baikal
- bookstack
- civicrm
- composer-require-checker
- cv
- davis
- deployer
- drupal
- adminer
- filesender
- agorakit
- engelsystem
- flarum_1
- flarum_2
- grocy
- firefly-iii
- kimai
- laravel
- invoiceplane
- loops-server
- firefly-iii-data-importer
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
- php84Packages.phing
- php84Packages.phive
- php84Packages.php-codesniffer
- movim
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
- phpPackages.phing (php85Packages.phing)
- phpPackages.phive (php85Packages.phive)
- phpPackages.php-codesniffer (php85Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php85Packages.php-cs-fixer)
- php84Packages.php-cs-fixer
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
- php86Packages.phing
- php86Packages.phive
- php86Packages.php-codesniffer
- php86Packages.php-cs-fixer
- php86Packages.php-parallel-lint
- php86Packages.phpinsights
- php86Packages.phpmd
- php86Packages.psalm
- phpPackages.php-parallel-lint (php85Packages.php-parallel-lint)
- phpdocumentor
- phpunit
- phpactor
- postfixadmin
- pretty-php
- psysh
- roave-backward-compatibility-check
- sculpin
- pixelfed
- speedtest-tracker
- strichliste
- snipe-it
- terminus
- vimPlugins.phpactor
- librenms

---
### `aarch64-linux`
:white_check_mark: 103 packages built:

- baikal
- bookstack
- adminer
- composer-require-checker
- cv
- davis
- civicrm
- agorakit
- drupal
- filesender
- deployer
- firefly-iii
- flarum_1
- flarum_2
- firefly-iii-data-importer
- engelsystem
- kimai
- laravel
- grocy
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
- movim
- php84Packages.cyclonedx-php-composer
- php84Packages.phan
- php84Packages.grumphp
- php84Packages.phive
- php84Packages.phing
- php84Packages.php-codesniffer
- php84Packages.php-parallel-lint
- php84Packages.phpinsights
- php84Packages.phpmd
- php84Packages.psalm
- phpPackages.box (php85Packages.box)
- phpPackages.castor (php85Packages.castor)
- phpPackages.composer (php85Packages.composer)
- phpPackages.composer-local-repo-plugin (php85Packages.composer-local-repo-plugin)
- phpPackages.cyclonedx-php-composer (php85Packages.cyclonedx-php-composer)
- php84Packages.php-cs-fixer
- phpPackages.grumphp (php85Packages.grumphp)
- librenms
- phpPackages.phive (php85Packages.phive)
- phpPackages.php-codesniffer (php85Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php85Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php85Packages.php-parallel-lint)
- phpPackages.phpinsights (php85Packages.phpinsights)
- phpPackages.phpmd (php85Packages.phpmd)
- phpPackages.psalm (php85Packages.psalm)
- phpPackages.phing (php85Packages.phing)
- php86Packages.castor
- php86Packages.composer
- php86Packages.composer-local-repo-plugin
- php86Packages.cyclonedx-php-composer
- php86Packages.grumphp
- php86Packages.phan
- php86Packages.phing
- php86Packages.phive
- phpPackages.phan (php85Packages.phan)
- php86Packages.php-codesniffer
- php86Packages.php-parallel-lint
- php86Packages.phpinsights
- php86Packages.phpmd
- php86Packages.psalm
- php86Packages.php-cs-fixer
- phpactor
- phpunit
- php86Packages.box
- postfixadmin
- pretty-php
- psysh
- roave-backward-compatibility-check
- sculpin
- phpdocumentor
- speedtest-tracker
- strichliste
- terminus
- snipe-it
- pixelfed
- vimPlugins.phpactor
