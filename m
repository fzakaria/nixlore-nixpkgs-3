From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icedtea_web: 1.7.1 -> 1.7.2 (plus CVE patches)
Date: Tue, 13 Aug 2019 23:03:19 +0000
Message-ID: <66444.c521041289@nixpkgs.nixlore.dev>
In-Reply-To: <66444@nixpkgs.nixlore.dev>
References: <66444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66444#issuecomment-521041289
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a distinct change in executable names

**Before**
```
result/bin
├── itweb-settings
├── javaws
└── policyeditor
```

**After**
```
result/bin
├── itweb-settings.sh
├── itw-modularjdk.args
├── javaws.sh
└── policyeditor.sh
```

I'd say that's backwards incompatible.
