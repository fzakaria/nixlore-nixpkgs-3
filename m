From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy on checks/logic in stdenv.mkDerivation
Date: Wed, 27 Sep 2017 14:12:03 +0000
Message-ID: <29847.c332534248@nixpkgs.nixlore.dev>
In-Reply-To: <29847@nixpkgs.nixlore.dev>
References: <29847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29847#issuecomment-332534248
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's better to do such checks in the builder (ideally in a separate setup hook).
