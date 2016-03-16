From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-x11: rewrite build
Date: Wed, 16 Mar 2016 02:57:44 +0000
Message-ID: <13950.c197128107@nixpkgs.nixlore.dev>
In-Reply-To: <13950@nixpkgs.nixlore.dev>
References: <13950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13950#issuecomment-197128107
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat
Also, all branches build except the beta branch because NVIDIA renamed `libGL.so.1` -> `libGL.so.1.0.0` in a point release and the generic builder is based on using major versions for such changes.
