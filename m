From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeoffice: 971 -> 973
Date: Tue, 19 Nov 2019 07:25:41 +0000
Message-ID: <73704.c555370836@nixpkgs.nixlore.dev>
In-Reply-To: <73704@nixpkgs.nixlore.dev>
References: <73704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73704#issuecomment-555370836
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the 96x96 application icons are not in the upstream tarball

```
$ find icons -name '*96*'
icons/pmd_96.png
icons/prd_oth_96.png
icons/prd_96.png
icons/pmd_mso_96.png
icons/pmd_oth_96.png
icons/tmd_96.png
icons/tmd_oth_96.png
icons/prd_mso_96.png
icons/tmd_mso_96.png
```

These are only the icons for the various MIME types.
