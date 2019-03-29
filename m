From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 29 Mar 2019 03:24:10 +0000
Message-ID: <51733.c477852406@nixpkgs.nixlore.dev>
In-Reply-To: <51733@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#issuecomment-477852406
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@averelld I'll be trying that right now. Although I want to know that by `enableNvidia = true;` this means the default runtime for ALL docker containers (even ones that are not using GPUs) will use nvidia's runtime. Is this recommended? My reading of nvidia's runtime is that it actually is just a "modified" version of runc, whatever that means.
