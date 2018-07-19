From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel 0.4 doesn't build on Darwin
Date: Thu, 19 Jul 2018 13:36:19 +0000
Message-ID: <30590.c406278500@nixpkgs.nixlore.dev>
In-Reply-To: <30590@nixpkgs.nixlore.dev>
References: <30590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30590#issuecomment-406278500
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I think we can close, since bazel is not yet buildable on Darwin and the newest version is `0.15.1`. We are working on getting it to build there, though.
