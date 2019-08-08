From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: disable tests for aarch64 linux
Date: Thu, 08 Aug 2019 11:26:56 +0000
Message-ID: <65926.c519479146@nixpkgs.nixlore.dev>
In-Reply-To: <65926@nixpkgs.nixlore.dev>
References: <65926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65926#issuecomment-519479146
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log looks like the *build* is actually failing and the tests only fail because the tested binaries were not created. Am I missing something? Why is it reasonable to disable tests here?
