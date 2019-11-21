From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: clean up
Date: Thu, 21 Nov 2019 01:05:12 +0000
Message-ID: <73841.c556727717@nixpkgs.nixlore.dev>
In-Reply-To: <73841@nixpkgs.nixlore.dev>
References: <73841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73841#issuecomment-556727717
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well we do have `testRunnerFlags` which is a blanket of simplicity, but then this could turn into adding one for every option

This is Hydra timing out so we would need to change `meta.timeout`.
