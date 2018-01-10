From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] init: create /dev/root in stage 2 too
Date: Wed, 10 Jan 2018 07:05:02 +0000
Message-ID: <33067.c356517816@nixpkgs.nixlore.dev>
In-Reply-To: <33067@nixpkgs.nixlore.dev>
References: <33067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33067#issuecomment-356517816
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason to create the symlink in stage 1 ? maybe I could remove it from there so that it isn't done twice (or check if it exists beforehand) ?
