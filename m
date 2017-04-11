From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add gtk3 to clutter buildInputs
Date: Tue, 11 Apr 2017 08:34:20 +0000
Message-ID: <24815.c293189231@nixpkgs.nixlore.dev>
In-Reply-To: <24815@nixpkgs.nixlore.dev>
References: <24815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24815#issuecomment-293189231
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment https://github.com/NixOS/nixpkgs/issues/12106#issuecomment-183447078 suggests that gtk3 is needed only as a `buildInput` to generate some file. Propagating build inputs is a bad practice that should generally be avoided.
