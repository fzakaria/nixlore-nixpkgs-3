From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: fix for bazel settings for intel mkl, dnnl
Date: Thu, 17 Oct 2019 20:10:44 +0000
Message-ID: <69454.c543341611@nixpkgs.nixlore.dev>
In-Reply-To: <69454@nixpkgs.nixlore.dev>
References: <69454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69454#issuecomment-543341611
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is blocked on #68014, which has already been reviewed by people with commit access but for some  reason not merged. I don't have time to review that right now.

This PR looks good to me, as long as mkl and dnnl are open source this should be a clear improvement :)
