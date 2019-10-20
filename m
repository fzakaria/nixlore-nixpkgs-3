From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MojoliciousPluginOpenAPI: init at 2.17
Date: Sun, 20 Oct 2019 15:42:52 +0000
Message-ID: <71377.c544263970@nixpkgs.nixlore.dev>
In-Reply-To: <71377@nixpkgs.nixlore.dev>
References: <71377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71377#issuecomment-544263970
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle Thx for testing on macOS. 

Since ExtUtils::CBuilder is a part of core modules, it could be related to the `ld: unknown option: -mmacosx-version-min=10.12` error message. I'll locate a Mac and try to fix the problem.
