From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: nixos-rebuild switch --upgrade fails with "This does not look like a tar archive"
Date: Wed, 17 Jun 2015 20:42:45 +0000
Message-ID: <8088.c112944422@nixpkgs.nixlore.dev>
In-Reply-To: <8088@nixpkgs.nixlore.dev>
References: <8088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8088#issuecomment-112944422
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error too.

```
$ nixos-version 
15.06pre64030.e1af50c (Dingo)
$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
$ nix-env --version
nix-env (Nix) 1.9pre4153_b64988b
$ curl --version
curl 7.42.1 (x86_64-unknown-linux-gnu) libcurl/7.42.1 OpenSSL/1.0.1m zlib/1.2.8 libssh2/1.5.0
Protocols: dict file ftp ftps gopher http https imap imaps pop3 pop3s rtsp scp sftp smb smbs smtp smtps telnet tftp 
Features: IPv6 Largefile NTLM NTLM_WB SSL libz TLS-SRP UnixSockets 
```
