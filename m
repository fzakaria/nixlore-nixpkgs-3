From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Configurable FFmpeg expression, fdk-aac library, license fixes
Date: Tue, 07 Jan 2014 14:09:48 +0000
Message-ID: <1461.c31739711@nixpkgs.nixlore.dev>
In-Reply-To: <1461@nixpkgs.nixlore.dev>
References: <1461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1461#issuecomment-31739711
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, we already have 5 variants of ffmpeg in Nixpkgs, do we really want another one?  In particular, why do we need both ffmpeg/2.x.nix and ffmpeg/configurable.nix, given that they both build version 2.1.1?
