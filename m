From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix service: try to downgrade schema
Date: Fri, 24 Feb 2017 10:38:09 +0000
Message-ID: <23117.c282260340@nixpkgs.nixlore.dev>
In-Reply-To: <23117@nixpkgs.nixlore.dev>
References: <23117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23117#issuecomment-282260340
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1:, this seems too hacky and potentially dangerous to me. (There is no guarantee that downgrading is possible, and it's likely to be lossy.)

Note BTW that Nix 1.11.7 adds forward compatibility with the 1.12 schema. (8ca944e009ce395c5040887527dfbcd06faeec39)
