From: "olealgoritme" <olealgoritme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Staging next
Date: Tue, 24 Mar 2020 04:11:03 +0000
Message-ID: <62209.c603003252@nixpkgs.nixlore.dev>
In-Reply-To: <62209@nixpkgs.nixlore.dev>
References: <62209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62209#issuecomment-603003252
X-GitHub-Login: olealgoritme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu That call trace in your log is a bug which disables DRM capabilities of the shitty proprietary NVIDIA driver. It was likely solved with this commit:  https://github.com/torvalds/linux/commit/8de679abc8ae81463d3fec495a21a6ca0a65bade
