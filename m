From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: improve usability
Date: Wed, 24 Jul 2019 14:17:33 +0000
Message-ID: <65213.c514651317@nixpkgs.nixlore.dev>
In-Reply-To: <65213@nixpkgs.nixlore.dev>
References: <65213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65213#issuecomment-514651317
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer: Can we put the workaround for the alternate `stdenv`s in place until we can figure out why they don't get the overrides automatically?

Propagating all buildInputs unconditionally might be a bit too much. Technically it is only necessary if the output contains archive libraries. Should I devise a heuristic for that?
