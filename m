From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with deps in build-bazel-package
Date: Wed, 25 Nov 2020 02:50:36 +0000
Message-ID: <87922.c733428897@nixpkgs.nixlore.dev>
In-Reply-To: <87922@nixpkgs.nixlore.dev>
References: <87922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87922#issuecomment-733428897
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I've been using `build --nofetch` and `build --nobuild` extensively in my builds, and they work much more consistently than `fetch`.
