From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnscrypt-proxy: make man 8 dnscrypt-proxy work
Date: Thu, 31 May 2018 21:14:26 +0000
Message-ID: <41039.c393682745@nixpkgs.nixlore.dev>
In-Reply-To: <41039@nixpkgs.nixlore.dev>
References: <41039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41039#issuecomment-393682745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41039&attempt_id=2ea2a307-8301-4edb-92e1-f7e1e3c56f94)

Attempted: tests.dnscrypt-proxy

Partial log (click to expand)
```
syncing
client: running command: sync
client# [   26.505736] dnscrypt-proxy[727]: Thu May 31 21:12:24 2018 [ERROR] Unable to retrieve server certificates
client: exit status 0
test script finished in 28.93s
cleaning up
killing client (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/7nj8gabhz5xxkg4i3m717lfs7mnnn522-vm-test-run-dnscrypt-proxy
```
