From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stage-1.nix_/_mktemp:_failed_to_create_directory_via_templa?= =?utf-8?q?te_=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_?= =?utf-8?q?system?=
Date: Fri, 02 Sep 2022 10:43:13 +0000
Message-ID: <73404.c1235347165@nixpkgs.nixlore.dev>
In-Reply-To: <73404@nixpkgs.nixlore.dev>
References: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-1235347165
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've linked another similar error to this issue: https://github.com/NixOS/nixpkgs/issues/156121#issuecomment-1037859714. It was [reported](https://matrix.to/#/%23nix%3Anixos.org/%24wXlh4mUmYEBpYKWmeyuLoAJwCD1kGMEn9aasARHN8To) that the same workaround (https://github.com/NixOS/nixpkgs/issues/156121#issuecomment-1037859714 ) works for that too. So, whatever the problem is, it's getting worse: it's not limited to initrd secrets but likely anything using the /tmp during the installation.
