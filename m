From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragments: init at 1.3
Date: Sun, 03 Mar 2019 23:46:41 +0000
Message-ID: <56793.c469078400@nixpkgs.nixlore.dev>
In-Reply-To: <56793@nixpkgs.nixlore.dev>
References: <56793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56793#issuecomment-469078400
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `find_library` should always omit `lib` prefix. This is an upstream bug.
