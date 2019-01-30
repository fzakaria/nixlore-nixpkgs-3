From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.favicon: init at 0.5.1
Date: Wed, 30 Jan 2019 09:37:02 +0000
Message-ID: <54920.r197979005@nixpkgs.nixlore.dev>
In-Reply-To: <54920@nixpkgs.nixlore.dev>
References: <54920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54920#pullrequestreview-197979005
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('pytest-runner')

`pytestrunner` needs to be added to `buildInputs`.
