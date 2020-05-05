From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia_x11 uses non-standard ICD filename
Date: Tue, 05 May 2020 17:02:15 +0000
Message-ID: <86620.c624180239@nixpkgs.nixlore.dev>
In-Reply-To: <86620@nixpkgs.nixlore.dev>
References: <86620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86620#issuecomment-624180239
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'll keep the file as `nvidia_icd.json` if it's bundled while for `i686-linux`, I'll create `nvidia-icd.i686.json`. I'm not sure if there's a point for creating both files for x86_64 since the file contents are the same.
