From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `emacsWithPackages` is broken after staging merge
Date: Wed, 03 Jan 2018 23:24:12 +0000
Message-ID: <33380.c355156362@nixpkgs.nixlore.dev>
In-Reply-To: <33380@nixpkgs.nixlore.dev>
References: <33380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33380#issuecomment-355156362
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/7f3ca3e21a22fd3101b40cadb86899542dec2e35#diff-7a1764865f30c6cb4c22c2654ebe9a38R358

is the line in question. See no more var and file parameters, just offsets.
