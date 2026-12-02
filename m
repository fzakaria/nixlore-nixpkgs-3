From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: ensure sshd works with alternative allocators
Date: Wed, 02 Dec 2026 23:05:45 +0000
Message-ID: <590565.c7361556829@nixpkgs.nixlore.dev>
In-Reply-To: <590565@nixpkgs.nixlore.dev>
References: <590565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590565#issuecomment-7361556829
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202230545.b-P126q3E9M2t7NUdjUz9EB3SS53RenM6HqlFUT-kOA@z>

Oh, and the NixOS test is great. We should probably do those for each popular allocator: losing remote admin on an allocator update is not good!
