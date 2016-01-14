From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia:Bump to 358.16
Date: Thu, 14 Jan 2016 12:31:41 +0000
Message-ID: <12272.c171632126@nixpkgs.nixlore.dev>
In-Reply-To: <12272@nixpkgs.nixlore.dev>
References: <12272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12272#issuecomment-171632126
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of these mentions the problem was a compile-time issue, and I had verified the module is built successfully with 4.2 kernel (but I'm only using it with 4.1 myself). I _think_ it should be fine now; nvidia probably fixed the problem in the meantime.
