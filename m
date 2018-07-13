From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerospike: init at 4.2.0.4
Date: Fri, 13 Jul 2018 01:20:59 +0000
Message-ID: <43428.c404697248@nixpkgs.nixlore.dev>
In-Reply-To: <43428@nixpkgs.nixlore.dev>
References: <43428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43428#issuecomment-404697248
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth do you know why the build is failing? I only see `is not supported on ‘aarch64-unknown-linux-gnu’, refusing to evaluate.`, which makes sense because the platform only includes `x86_64-linux`.
