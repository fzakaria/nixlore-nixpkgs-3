From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-remote-s3: init at 0.4.2
Date: Thu, 12 Nov 2026 00:10:10 +0000
Message-ID: <586938.r5867045991@nixpkgs.nixlore.dev>
In-Reply-To: <586938@nixpkgs.nixlore.dev>
References: <586938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586938#pullrequestreview-5867045991
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112001010.tXnTg_l9MU_QGoXbrI500RBMJT4cgTrkUFjxRNV0RaY@z>

Changes requested.

```nix
  dependencies = [
    python3.pkgs.boto3
    python3.pkgs.botocore
    python3.pkgs.urllib3
  ];
```

`python3Packages` is preferred over `python3.pgks` nowadays.

See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md for details.

Otherwise LGTM.
