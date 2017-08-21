From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Empy array workaround for native stdenv
Date: Mon, 21 Aug 2017 20:55:04 +0000
Message-ID: <28415.c323850543@nixpkgs.nixlore.dev>
In-Reply-To: <28415@nixpkgs.nixlore.dev>
References: <28415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28415#issuecomment-323850543
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant @shell@ gets expanded to /bin/bash so that the script bin/ld starts with:
#! /bin/bash
