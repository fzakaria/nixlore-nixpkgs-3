From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: we don't need to build vendored packages
Date: Sat, 16 Apr 2016 23:47:06 +0000
Message-ID: <14493.c210925196@nixpkgs.nixlore.dev>
In-Reply-To: <14493@nixpkgs.nixlore.dev>
References: <14493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14493#issuecomment-210925196
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a good thing to me - there should be no need to explicitly build anything in a vendor/ subtree in a go project's sources, unless there's some pretty unusual situation like the project itself being called "vendor".
