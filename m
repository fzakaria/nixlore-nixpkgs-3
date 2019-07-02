From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Additional vim plugin names
Date: Tue, 02 Jul 2019 04:25:18 +0000
Message-ID: <64085.c507512737@nixpkgs.nixlore.dev>
In-Reply-To: <64085@nixpkgs.nixlore.dev>
References: <64085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64085#issuecomment-507512737
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well Ideally you would `git add -p` the added plugin and have the updates for already existing plugins in a separate commit.
To sum up:
1/ a commit that updates existing plugins
2/ a list of commits with each commit adding the plugin: vimPlugins.<NAME>: init at X.Y
