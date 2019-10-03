From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.JSONValidator: init at 3.15
Date: Thu, 03 Oct 2019 17:54:05 +0000
Message-ID: <70335.c538054983@nixpkgs.nixlore.dev>
In-Reply-To: <70335@nixpkgs.nixlore.dev>
References: <70335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70335#issuecomment-538054983
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`DataValidateDomain`, `DataValidateIP`, `NetIDNEncode` are added to enable additional format validations.

`YAMLLibYAML` is added to allow loading JSON schemas in YAML format. https://metacpan.org/source/JHTHORSEN/JSON-Validator-3.15/t/load-yaml.t
