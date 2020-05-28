From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with deps in build-bazel-package
Date: Thu, 28 May 2020 18:24:28 +0000
Message-ID: <87922.c635517845@nixpkgs.nixlore.dev>
In-Reply-To: <87922@nixpkgs.nixlore.dev>
References: <87922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87922#issuecomment-635517845
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the `build --build=false` actually fetches the dependencies then I'm for this change. It does end up making the deps derivation smaller anyway by fetching only what it needs. @Wulfsta have you tried if it works?
