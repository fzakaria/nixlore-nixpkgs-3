From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notbit: Error connecting to IPC socket: No such file or directory
Date: Tue, 05 Jan 2016 18:15:45 +0000
Message-ID: <12163.c169086518@nixpkgs.nixlore.dev>
In-Reply-To: <12163@nixpkgs.nixlore.dev>
References: <12163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12163#issuecomment-169086518
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like notbit doesn't actually work with the current protocol version (https://github.com/bpeel/notbit/issues/9), so there is little incentive to fix this.
