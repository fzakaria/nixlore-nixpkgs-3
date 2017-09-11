From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nilearn: 0.2.5 -> 0.3.1
Date: Mon, 11 Sep 2017 13:58:01 +0000
Message-ID: <29178.c328537387@nixpkgs.nixlore.dev>
In-Reply-To: <29178@nixpkgs.nixlore.dev>
References: <29178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29178#issuecomment-328537387
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test fails on Darwin and I can't debug it. Could I disable it for darwin?
`disable = stdenv.isDarwin`
