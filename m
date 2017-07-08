From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttf_envy_code_r: init at preview7
Date: Sat, 08 Jul 2017 09:26:06 +0000
Message-ID: <27165.c313845211@nixpkgs.nixlore.dev>
In-Reply-To: <27165@nixpkgs.nixlore.dev>
References: <27165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27165#issuecomment-313845211
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, if two packages define the same path, they will collide when getting linked into the same environment.
