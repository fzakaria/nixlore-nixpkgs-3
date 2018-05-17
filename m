From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mail-parser: init at 3.3.1
Date: Thu, 17 May 2018 06:34:12 +0000
Message-ID: <40353.c389760027@nixpkgs.nixlore.dev>
In-Reply-To: <40353@nixpkgs.nixlore.dev>
References: <40353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40353#issuecomment-389760027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40353&attempt_id=71a6f4f8-17dd-4392-8c47-7bce7c24a7e4)

Attempted: python2.pkgs.mail-parser, python3.pkgs.mail-parser

Partial log (click to expand)
```
        "StartBoundaryNotFoundDefect: The claimed start boundary was never found.",
        "MultipartInvariantViolationDefect: A message claimed to be a multipart but no subparts were found."
      ]
    }
  ],
  "defects_categories": [
    "MultipartInvariantViolationDefect",
    "StartBoundaryNotFoundDefect"
  ]
}
```
