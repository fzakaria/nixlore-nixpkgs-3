From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: mostly patch updates
Date: Sun, 03 Feb 2019 10:36:10 +0000
Message-ID: <54186.c460040505@nixpkgs.nixlore.dev>
In-Reply-To: <54186@nixpkgs.nixlore.dev>
References: <54186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54186#issuecomment-460040505
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed many new `google-cloud-*` failures on staging-next Hydra:
```
Collecting google-cloud-core<0.30dev,>=0.29.0 (from google-cloud-dns==0.29.2)
  Could not find a version that satisfies the requirement google-cloud-core<0.30dev,>=0.29.0 (from google-cloud-dns==0.29.2) (from versions: )
No matching distribution found for google-cloud-core<0.30dev,>=0.29.0 (from google-cloud-dns==0.29.2)
```
... so you just forgot commit with `google-cloud-core` update somewhere?  (I don't know your workflow.)
