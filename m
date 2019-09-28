From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: Make vulkan library path absolute for >= 435.
Date: Sat, 28 Sep 2019 13:46:47 +0000
Message-ID: <69820.c536191409@nixpkgs.nixlore.dev>
In-Reply-To: <69820@nixpkgs.nixlore.dev>
References: <69820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69820#issuecomment-536191409
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactored such that it never writes to `nvidia_icd.json` but always to `nvidia_icd.json.fixed` which is then installed. Also added some spacing and comments.
