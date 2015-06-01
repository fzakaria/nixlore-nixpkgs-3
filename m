From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP extend gitolite module to allow declarative configuration.
Date: Mon, 01 Jun 2015 01:43:24 +0000
Message-ID: <7949.c107278925@nixpkgs.nixlore.dev>
In-Reply-To: <7949@nixpkgs.nixlore.dev>
References: <7949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7949#issuecomment-107278925
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed all the type.path to either path or string. So you can now specify most of the new values via a string or a path.
