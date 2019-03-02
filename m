From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.libarcus: use pkgs.protobuf as input
Date: Sat, 02 Mar 2019 13:57:50 +0000
Message-ID: <56696.r209868884@nixpkgs.nixlore.dev>
In-Reply-To: <56696@nixpkgs.nixlore.dev>
References: <56696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56696#pullrequestreview-209868884
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please move protobuf from `propagatedBuildInputs` to `buildInputs`.
