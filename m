From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include Tensorflow C++ Artifacts
Date: Sat, 04 Nov 2017 08:21:17 +0000
Message-ID: <31046.c341880225@nixpkgs.nixlore.dev>
In-Reply-To: <31046@nixpkgs.nixlore.dev>
References: <31046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31046#issuecomment-341880225
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we would want to build C++ parts of Tensorflow separately, and then make its Python parts link to them. I imagine it would be one hell of a task however, given Bazel. Either way, most of the derivations code should be shared.

I don't have time to do this soon but hope I can return to this later (or maybe someone else wants to try? :3)
