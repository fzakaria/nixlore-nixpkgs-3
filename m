From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdevelop: 4.7.1 -> 4.7.3
Date: Tue, 15 Mar 2016 09:08:58 +0000
Message-ID: <13843.c196730718@nixpkgs.nixlore.dev>
In-Reply-To: <13843@nixpkgs.nixlore.dev>
References: <13843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13843#issuecomment-196730718
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's typical that missing `ui_*.h` is due to parallel make. Those are generated during build from `*.ui`.
