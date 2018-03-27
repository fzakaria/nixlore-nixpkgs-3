From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03 Zero Hydra Failures (generic + x86_64-linux)
Date: Tue, 27 Mar 2018 20:45:37 +0000
Message-ID: <36453.c376669255@nixpkgs.nixlore.dev>
In-Reply-To: <36453@nixpkgs.nixlore.dev>
References: <36453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36453#issuecomment-376669255
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few of the fixes mentioned above (plus some others) were merged into master but have not made it into 18.03 yet according to [latest hydra build](https://hydra.nixos.org/eval/1444077). As the release date is near, here's a little checklist to help ensure no existing fix is accidentally forgotten. Everyone please feel free to edit/check off.

- [x] godot #34971 -> #37937
- [x] gosmore #37285 -> #37938
- [x] kmsxx #37653 -> #37939
- [x] mythtv #37348  -> #37940
- [x] notary #36804 -> #37941
- [x] opal #37776  -> #37942
- [x] s3ql https://github.com/NixOS/nixpkgs/commit/e3db2501f9ec3271d8dd0c76ea7938650cee5589 -> #37944
- [x] telepathy-gabble #37702 done but hydra appears to cache old failure of source tarball

Edit: Thanks @srhb for the super quick response - everything done in record time!
