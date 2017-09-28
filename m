From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: amdgpu-pro update
Date: Thu, 28 Sep 2017 10:46:36 +0000
Message-ID: <29698.c332799441@nixpkgs.nixlore.dev>
In-Reply-To: <29698@nixpkgs.nixlore.dev>
References: <29698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29698#issuecomment-332799441
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea how to test opencl. So I tried:
```
[myprompt:~]$ nix-shell -p opencl-info
[nix-shell:~]$ opencl-info
ERROR: clGetPlatformIDs(-1001)
```
So I guess there is something wrong there. 

Other than that I didn't encounter anything that would prohibit a merge.
