From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change pmount download address and add platforms
Date: Tue, 24 Dec 2013 10:00:45 +0000
Message-ID: <1406.c31165933@nixpkgs.nixlore.dev>
In-Reply-To: <1406@nixpkgs.nixlore.dev>
References: <1406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1406#issuecomment-31165933
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why use pmount anyway? NixOS uses udisks to allow non-root users to mount devices.
