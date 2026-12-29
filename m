From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy: 7.3.19 -> 8.1.1
Date: Tue, 29 Dec 2026 19:13:47 +0000
Message-ID: <584977.c8196881803@nixpkgs.nixlore.dev>
In-Reply-To: <584977@nixpkgs.nixlore.dev>
References: <584977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584977#issuecomment-8196881803
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin build fails

```
error: install_name_tool: changing install names or rpaths can't be redone for: /nix/store/qqh77m10ljk1g6q4yl8vcxvyhhm9vyw5-pypy_prebuilt-8.1.1/bin/pypy (for architecture arm64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
```
