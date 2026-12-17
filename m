From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Thu, 17 Dec 2026 19:41:03 +0000
Message-ID: <601905.c7818439930@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#issuecomment-7818439930
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the run.

> ✅ → ❌ · 10 packages (5 unique)

All of the new failures are due to timing out while booting the VM. It seems like the VM is booting but too slowly. I don't think it's related to bcachefs.

I just tried building `bcachefs-tools.tests.smoke-test` locally, although on `x86_64-linux`, and it succeed.
