From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tint2: 15.1 -> 15.2
Date: Mon, 02 Oct 2017 22:02:24 +0000
Message-ID: <30028.c333678136@nixpkgs.nixlore.dev>
In-Reply-To: <30028@nixpkgs.nixlore.dev>
References: <30028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30028#issuecomment-333678136
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please limit `platforms` to Linux since macOS is not supported and fails the tests: https://travis-ci.org/NixOS/nixpkgs/builds/282399289
