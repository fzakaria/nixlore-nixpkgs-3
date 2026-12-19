From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onnxruntime
Date: Sat, 19 Dec 2026 01:01:53 +0000
Message-ID: <604169.c7857960508@nixpkgs.nixlore.dev>
In-Reply-To: <604169@nixpkgs.nixlore.dev>
References: <604169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604169#issuecomment-7857960508
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like it built now on hydra after it was retried. that failure resembles a gc race which is a hydra bug that occasionally happens, but is hopefully fixed now.
