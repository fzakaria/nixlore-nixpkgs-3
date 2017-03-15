From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: tests: firefox: make more comprehensive
Date: Wed, 15 Mar 2017 16:31:38 +0000
Message-ID: <23924.c286799333@nixpkgs.nixlore.dev>
In-Reply-To: <23924@nixpkgs.nixlore.dev>
References: <23924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23924#issuecomment-286799333
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, no.  trunk-combined eval is repeatedly throwing
```
hydra-eval-jobs returned signal 6:
Too many heap sections: Increase MAXHINCR or MAX_HEAP_SECTS
```
and consequently hasn't had a successful evaluation for two days.  EDIT: at least plain trunk jobset evaluated now, after a few attempts...
