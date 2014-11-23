From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: Check the content of colliding paths.
Date: Sun, 23 Nov 2014 20:53:47 +0000
Message-ID: <5096.c64134158@nixpkgs.nixlore.dev>
In-Reply-To: <5096@nixpkgs.nixlore.dev>
References: <5096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5096#issuecomment-64134158
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will also catch non-deterministic builds, something we can't do much about, right? So should there be a whitelist?
