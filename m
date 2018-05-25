From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: custom config key types
Date: Fri, 25 May 2018 00:59:01 +0000
Message-ID: <40686.r123218056@nixpkgs.nixlore.dev>
In-Reply-To: <40686@nixpkgs.nixlore.dev>
References: <40686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40686#pullrequestreview-123218056
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of taking a raw string, let's take a list of key types, and have the module take care of concatenting them with commas. I also think it would be nice to have a separate option to handle the potenial `+/-` potential prefixes.
