From: "krgn" <krgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update fsharp to 4.0.0.4
Date: Mon, 09 Nov 2015 17:13:11 +0000
Message-ID: <10900.c155128652@nixpkgs.nixlore.dev>
In-Reply-To: <10900@nixpkgs.nixlore.dev>
References: <10900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10900#issuecomment-155128652
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand whats going on in this build (or when I try to test this PR with `nox-preview`). Why is it that my actual package builds, but then a ton of other packages that are not strictly related or dependencies of my packages get rebuilt?
