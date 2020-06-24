From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox in bootstrap-tools doesn't work in WSL
Date: Wed, 24 Jun 2020 17:27:52 +0000
Message-ID: <24954.c648958187@nixpkgs.nixlore.dev>
In-Reply-To: <24954@nixpkgs.nixlore.dev>
References: <24954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24954#issuecomment-648958187
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer that sounds right to me. I recently upgraded to Win 20.04 & tried on a fresh Ubuntu WSL install, assuming it would upgrade to WSL2 automatically, didn't realize I missed a few steps. trying to fix now.

EDIT: fixed by upgrading to WSL2. For future reference, the way to check is (via command-line): ``wsl -l -v``.
