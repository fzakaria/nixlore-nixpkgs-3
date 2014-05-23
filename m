From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build ppl and gmp correctly for building gcc48 on darwin
Date: Fri, 23 May 2014 14:45:20 +0000
Message-ID: <2522.c44018692@nixpkgs.nixlore.dev>
In-Reply-To: <2522@nixpkgs.nixlore.dev>
References: <2522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2522#issuecomment-44018692
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-fexceptions` flag is uncontroversial, IMHO, but I worry a little what those `--disable-ppl_XYZ` flags mean for non-Darwin platforms, such as Linux, which clearly had no trouble with the way these libraries were build so far?
