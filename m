From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin
Date: Tue, 26 Jun 2018 14:13:49 +0000
Message-ID: <42609.c400324215@nixpkgs.nixlore.dev>
In-Reply-To: <42609@nixpkgs.nixlore.dev>
References: <42609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42609#issuecomment-400324215
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, as I mentioned in https://github.com/NixOS/nixpkgs/pull/40525#issuecomment-399807489 it's because Xcode isn't installed on the hydra machines. The error this PR fixes appears much later.
