From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix python stub paths
Date: Tue, 15 Jan 2019 15:36:40 +0000
Message-ID: <53988.c454436126@nixpkgs.nixlore.dev>
In-Reply-To: <53988@nixpkgs.nixlore.dev>
References: <53988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53988#issuecomment-454436126
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a slight correction:
* fix the missing `callPackage` (`meta` is not evaluated by default, so the missing symbol did not throw an error).
* Rename the test file to use more conventional `-`.
* allow substitutes in `runLocal`
