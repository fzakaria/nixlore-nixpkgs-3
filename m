From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Mon, 18 Jun 2018 13:28:20 +0000
Message-ID: <42075.c398053707@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-398053707
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't exactly fix the issue as you forgot to remove gtksourceview from where it was before.

I think the "Taskset/Cpuset not available on your platform!" issue may be a symptom of running it in a virtual machine. I'll make a full disk backup and try it on real hardware.
