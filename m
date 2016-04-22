From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode
Date: Fri, 22 Apr 2016 14:55:47 +0000
Message-ID: <14891.c213462707@nixpkgs.nixlore.dev>
In-Reply-To: <14891@nixpkgs.nixlore.dev>
References: <14891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14891#issuecomment-213462707
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know of a single distribution that has packaged libcef, heck even Chromium is not accepted into many repos because of its excessive bundling/forking of other libraries. Having maintained a partially source-based Brackets rpm over the last few years, I don't think its worth the effort, at least not until upstream makes some changes to help packaging.
