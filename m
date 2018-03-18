From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Sun, 18 Mar 2018 08:13:00 +0000
Message-ID: <36842.c373980274@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373980274
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, technically I want to add a third level: we try to run the application's unit test, we sometimes have NixOS-level tests for applications and I want to have tests that are minimal but realistic integration tests from application point of view, but unit tests from the point of view of Nixpkgs/NixOS.
