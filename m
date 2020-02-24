From: "tolbrino" <tolbrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia: blacklist i2c_nvidia_gpu
Date: Mon, 24 Feb 2020 19:48:41 +0000
Message-ID: <69429.c590516144@nixpkgs.nixlore.dev>
In-Reply-To: <69429@nixpkgs.nixlore.dev>
References: <69429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69429#issuecomment-590516144
X-GitHub-Login: tolbrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into the situation where this timeout occurs. However, is that also the case for GPUs which have a Type-C output? If not, this change would disable that functionality for those.
