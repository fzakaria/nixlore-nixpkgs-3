From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sourceRoot` requires specifing the base directory?
Date: Fri, 03 Nov 2017 04:23:50 +0000
Message-ID: <31172.c341620181@nixpkgs.nixlore.dev>
In-Reply-To: <31172@nixpkgs.nixlore.dev>
References: <31172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31172#issuecomment-341620181
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm... So you're saying that the parent directory is always used? Seems like an odd choice, to consider the owning directory name a part of the build, when only the content of it is important...
