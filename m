From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scikit-build: init at 0.8.1
Date: Tue, 29 Jan 2019 15:54:48 +0000
Message-ID: <54890.c458593795@nixpkgs.nixlore.dev>
In-Reply-To: <54890@nixpkgs.nixlore.dev>
References: <54890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54890#issuecomment-458593795
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could not find suitable distribution for Requirement.parse('pytest-runner<3dev,>=2.0')

You will need to patch the source to allow a more recent version of pytest-runner.
