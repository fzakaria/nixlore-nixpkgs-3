From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeKernelHeaders: expose via passthru, support kernel 5.3 and newer
Date: Mon, 06 Jan 2020 18:16:44 +0000
Message-ID: <77103.c571249082@nixpkgs.nixlore.dev>
In-Reply-To: <77103@nixpkgs.nixlore.dev>
References: <77103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77103#issuecomment-571249082
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really. You could add the function to its own `passthru`. You would then get `linuxHeaders.makeLinuxHeaders`.
