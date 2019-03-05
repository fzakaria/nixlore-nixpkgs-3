From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.09] X-Server fails to start since latest update
Date: Tue, 05 Mar 2019 19:56:26 +0000
Message-ID: <56904.c469834691@nixpkgs.nixlore.dev>
In-Reply-To: <56904@nixpkgs.nixlore.dev>
References: <56904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56904#issuecomment-469834691
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any chance your `services.xserver.videoDriver` is incorrect?
I have not seen any issues with the updated kernels yet.
