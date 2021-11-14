From: "apteryks" <apteryks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Solve the libGL ABI problem
Date: Sun, 14 Nov 2021 01:55:49 +0000
Message-ID: <31189.c968189973@nixpkgs.nixlore.dev>
In-Reply-To: <31189@nixpkgs.nixlore.dev>
References: <31189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31189#issuecomment-968189973
X-GitHub-Login: apteryks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, this problem is the cost to pay to support closed source drivers (AMD, NVIDIA), right?  Otherwise, mesa covers all the free software drivers available at least on GNU/Linux and thus should be safe to rely on for libGL.so.  Is my understanding correct?
