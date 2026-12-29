From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/victorialogs: switch from systemd-journal-upload to alloy
Date: Tue, 29 Dec 2026 14:59:02 +0000
Message-ID: <608920.c8189631723@nixpkgs.nixlore.dev>
In-Reply-To: <608920@nixpkgs.nixlore.dev>
References: <608920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608920#issuecomment-8189631723
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Guelakais we (as in @NixOS/systemd ) intend to deprecate systemd journal remote, due to maintainability, reliability and security concerns. From what i gathered of the people i talked to, alloy is the current backend of choice here.
