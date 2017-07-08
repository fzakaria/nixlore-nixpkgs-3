From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttf_envy_code_r: init at preview7
Date: Sat, 08 Jul 2017 09:36:33 +0000
Message-ID: <27165.c313845607@nixpkgs.nixlore.dev>
In-Reply-To: <27165@nixpkgs.nixlore.dev>
References: <27165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27165#issuecomment-313845607
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged to master and 17.03.  I just switched `unzip` to `nativeBuildInputs`, which would only make a difference when cross-compiling...
