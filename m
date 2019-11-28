From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: 0.22.0 doesn't build in Darwin sandbox
Date: Thu, 28 Nov 2019 12:26:57 +0000
Message-ID: <58558.c559475529@nixpkgs.nixlore.dev>
In-Reply-To: <58558@nixpkgs.nixlore.dev>
References: <58558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58558#issuecomment-559475529
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this is clearly because of https://github.com/bazelbuild/bazel/blob/master/src/BUILD#L40-L42. I fear these things need to be hunted down one by one.

I do lack a environment to test this. Mac users welcome ;-)
