From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Wed, 01 Nov 2017 19:42:22 +0000
Message-ID: <22211.c341216983@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-341216983
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm all for sensible defaults, but I don't think there is such a thing for disk size. IMO NixOps ought to refuse to create a volume if you don't give it a size.
