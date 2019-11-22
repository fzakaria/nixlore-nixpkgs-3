From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix shell in ammonite package #68151
Date: Fri, 22 Nov 2019 12:34:51 +0000
Message-ID: <73905.c557515618@nixpkgs.nixlore.dev>
In-Reply-To: <73905@nixpkgs.nixlore.dev>
References: <73905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73905#issuecomment-557515618
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you considered using `#!/usr/bin/env bash` because `#!/bin/sh` is not always `bash`. Otherwise :+1: LGTM
