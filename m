From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: S3 backed AMIs only have 2GB for root partition
Date: Tue, 22 Nov 2016 12:34:04 +0000
Message-ID: <20596.c262229509@nixpkgs.nixlore.dev>
In-Reply-To: <20596@nixpkgs.nixlore.dev>
References: <20596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20596#issuecomment-262229509
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that nobody's complained about this in over a year is probably reasonable indication that nobody uses the instance store AMIs anyway. Amazon's been discouraging/phasing out the instance store for a while. At some point (maybe 17.03 or the next release) it'll probably make sense for us to stop generating those AMIs.
