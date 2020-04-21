From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: make builds reproducible
Date: Tue, 21 Apr 2020 19:40:39 +0000
Message-ID: <85659.c617373197@nixpkgs.nixlore.dev>
In-Reply-To: <85659@nixpkgs.nixlore.dev>
References: <85659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85659#issuecomment-617373197
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which "whole build system"?

I thought you are suggesting there should be a hook that adds `-n` to GZIP and the packager would need to add this hook explicitly to their package definition. What I mean is that maybe we can make this a default behavior in the whole nixpkgs, so it does not have to be added by packagers to each packages individually.
