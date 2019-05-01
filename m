From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: overridable stdenv, and propagatedBuildInputs
Date: Wed, 01 May 2019 11:59:34 +0000
Message-ID: <58212.c488265641@nixpkgs.nixlore.dev>
In-Reply-To: <58212@nixpkgs.nixlore.dev>
References: <58212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58212#issuecomment-488265641
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the HEAD of my modified branch is at a89441cd584ff459469f7c75b0e02d32b57949e. I'm leaving PR untouched for now.

**EDIT**: just saw that you replied while I was typing. Parts of the below message are no longer relevant.

We really need a mechanism to keep the crates.io package list smaller and thus should document  / automate the process on how to generate the current list. If packages drop out of nixpkgs and those dependencies are no longer used we shouldn't carry it on forever.
