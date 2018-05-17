From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mail-parser: init at 3.3.1
Date: Thu, 17 May 2018 06:39:04 +0000
Message-ID: <40353.c389760951@nixpkgs.nixlore.dev>
In-Reply-To: <40353@nixpkgs.nixlore.dev>
References: <40353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40353#issuecomment-389760951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40353&attempt_id=9568b88e-dc5a-4aea-9f0a-dd899df298a3)

Attempted: python2.pkgs.mail-parser, python3.pkgs.mail-parser

Partial log (click to expand)
```
      ]
    }
  ],
  "defects_categories": [
    "MultipartInvariantViolationDefect",
    "StartBoundaryNotFoundDefect"
  ]
}
/nix/store/819dksk3cm5jndj4kdpi5cndhd1sy26j-python2.7-mail-parser-3.3.1
/nix/store/lamxjaljnsbsvfsci4384y58vjybqhkf-python3.6-mail-parser-3.3.1
```
