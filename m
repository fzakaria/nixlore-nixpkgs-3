From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icedtea_web: 1.7.1 -> 1.7.2 (plus CVE patches)
Date: Wed, 14 Aug 2019 21:11:55 +0000
Message-ID: <66444.c521420462@nixpkgs.nixlore.dev>
In-Reply-To: <66444@nixpkgs.nixlore.dev>
References: <66444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66444#issuecomment-521420462
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building 65729e08178c25139683316d3c246e35a4643e80 I get
```
result/bin
├── itweb-settings
├── javaws
└── policyeditor
```

On 7a859977bcdc3461bf95129612a7945bb452c8c2
```
result/bin
├── itweb-settings.sh
├── itw-modularjdk.args
├── javaws.sh
└── policyeditor.sh
```

Perhaps something's up with my setup, could you build those two revisions and see the diff?
