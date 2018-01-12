From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.10 -> 17.40
Date: Fri, 12 Jan 2018 22:54:19 +0000
Message-ID: <33685.c357376855@nixpkgs.nixlore.dev>
In-Reply-To: <33685@nixpkgs.nixlore.dev>
References: <33685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33685#issuecomment-357376855
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got all the major bits tested except OpenCL.  I tried `clinfo` from `amdappsdk`, but it just crashed.

Any suggestions for testing CL with something in nixpkgs?

I also removed WIP because this is at least working, unlike what's there, although I wouldn't mind confirmation on some other GPUs.
