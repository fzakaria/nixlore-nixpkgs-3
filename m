From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli: 1.11.185 -> 1.14.6
Date: Fri, 08 Dec 2017 16:06:55 +0000
Message-ID: <32441.r82198330@nixpkgs.nixlore.dev>
In-Reply-To: <32441@nixpkgs.nixlore.dev>
References: <32441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32441#pullrequestreview-82198330
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just some minor nitpicks:
`s3transfer`, `botocore` and `boto3` commit messages should be prefixed with `pythonPackages` in commit messages
`boto3` is not python 2.7 specific
