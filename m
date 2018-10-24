From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.mail-parser: 3.3.1 -> 3.4.1
Date: Wed, 24 Oct 2018 09:08:44 +0000
Message-ID: <48974.c432577199@nixpkgs.nixlore.dev>
In-Reply-To: <48974@nixpkgs.nixlore.dev>
References: <48974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48974#issuecomment-432577199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48974&attempt_id=38d402a2-83fc-445f-85bc-af5436dc8513)

Attempted: python36Packages.mail-parser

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
