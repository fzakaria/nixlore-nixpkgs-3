From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openmw-tes3mp: init at 0.6.0
Date: Tue, 01 Aug 2017 13:09:51 +0000
Message-ID: <27646.c319365090@nixpkgs.nixlore.dev>
In-Reply-To: <27646@nixpkgs.nixlore.dev>
References: <27646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27646#issuecomment-319365090
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Oh, didn't know... `.git` is left for revision check, just didn't noticed it until tried to connect to public servers. So it's to add hash info during build https://github.com/TES3MP/TES3MP/blob/master/cmake/GitVersion.cmake
without hash stored you will not able to connect to any public server.
I will add your solution then.
