From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 10.0.2 -> 10.1.1
Date: Tue, 14 Nov 2017 11:50:49 +0000
Message-ID: <31208.c344235441@nixpkgs.nixlore.dev>
In-Reply-To: <31208@nixpkgs.nixlore.dev>
References: <31208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31208#issuecomment-344235441
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do not do this again in the future without actually testing a fresh install and an upgrade of an existing instance. On my many gitlab bumps in the past, I've experienced a fair share of problems.

Gitlab frequently breaks compatibility for instance in regard to system configuration. They can fix this themselves with their omnibus packaging and the docker images but won't mention every change in the release notes. You should also read the upgrade notes but they aren't complete either. :crying_cat_face:
