From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Thu, 29 Dec 2016 07:31:32 +0000
Message-ID: <21416.c269592431@nixpkgs.nixlore.dev>
In-Reply-To: <21416@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#issuecomment-269592431
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of the last push, @kamilchm's test cases pass (with some minor edits, e.g. using mesos executor instead of docker). There are also a handful of new module options that I've found useful while testing Mesos locally and in the NixOS tests.
