From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonfire: init at 0.0.7
Date: Sun, 01 Oct 2017 08:17:30 +0000
Message-ID: <29813.c333361083@nixpkgs.nixlore.dev>
In-Reply-To: <29813@nixpkgs.nixlore.dev>
References: <29813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29813#issuecomment-333361083
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@womfoo The package installs some extraneous files:
```
$ tree result/
├── AUTHORS.rst
├── bin
│   └── bonfire
…
├── LICENSE.txt
├── nix-support
│   └── propagated-native-build-inputs
├── README.rst
└── requirements.txt
```
Can you fix that?
