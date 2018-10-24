From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.mail-parser: 3.3.1 -> 3.4.1
Date: Wed, 24 Oct 2018 09:26:55 +0000
Message-ID: <48974.c432583332@nixpkgs.nixlore.dev>
In-Reply-To: <48974@nixpkgs.nixlore.dev>
References: <48974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48974#issuecomment-432583332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48974&attempt_id=7f428ace-19ec-4350-8c94-704e0a09d354)

Attempted: python36Packages.mail-parser

Partial log (click to expand)
```
        "MultipartInvariantViolationDefect: A message claimed to be a multipart but no subparts were found."
      ]
    }
  ],
  "defects_categories": [
    "MultipartInvariantViolationDefect",
    "StartBoundaryNotFoundDefect"
  ]
}
/nix/store/0wb8mmv71pflpdr9xi8649zf2z450pl7-python3.6-mail-parser-3.4.1
```
