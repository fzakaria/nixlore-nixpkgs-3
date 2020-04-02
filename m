From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ursadb: init at v1.2.0
Date: Thu, 02 Apr 2020 16:56:48 +0000
Message-ID: <83905.c607967498@nixpkgs.nixlore.dev>
In-Reply-To: <83905@nixpkgs.nixlore.dev>
References: <83905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83905#issuecomment-607967498
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Throws an error when I try to run it:
```
nix-shell:~/.cache/nixpkgs-review/pr-83905/results/ursadb/bin]$ ./ursadb_new ~/tmp/mydb

[nix-shell:~/.cache/nixpkgs-review/pr-83905/results/ursadb/bin]$ ./ursadb ~/tmp/mydb 2048
terminate called after throwing an instance of 'zmq::error_t'
  what():  Invalid argument
Aborted (core dumped)
```
