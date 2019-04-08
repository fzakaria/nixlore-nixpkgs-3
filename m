From: "dhl" <dhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aws-lambda-builders: init at 0.2.1
Date: Mon, 08 Apr 2019 06:35:54 +0000
Message-ID: <59089.c480702409@nixpkgs.nixlore.dev>
In-Reply-To: <59089@nixpkgs.nixlore.dev>
References: <59089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59089#issuecomment-480702409
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I've added implemented all the suggested changes and squashed them:

1. Fix homepage URL
2. Remove trailing period in description
3. Fetch from GitHub to get tests
4. Run functional tests (unit and integration tests not working)
5. Disabled for python 3.5
6. Remove adding myself to `maintainers.nix` (merged in #59088)
