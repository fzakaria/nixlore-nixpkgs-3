From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix shell into python package with c extensions fails building
Date: Mon, 14 Nov 2016 19:19:58 +0000
Message-ID: <20415.c260433430@nixpkgs.nixlore.dev>
In-Reply-To: <20415@nixpkgs.nixlore.dev>
References: <20415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20415#issuecomment-260433430
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell default.nix  --pure
Obtaining file:///tmp/borg
Requirement already satisfied (use --upgrade to upgrade): msgpack-python>=0.4.6 in /nix/store/wi7anwhg3afg978vmf2q75mr9vyirrlz-python3.4-msgpack-python-0.4.7/lib/python3.4/site-packages (from borgbackup==0.23.1.dev2164+ng4cb08da)
Installing collected packages: borgbackup
  Running setup.py develop for borgbackup
Successfully installed borgbackup
You are using pip version 8.1.2, however version 9.0.1 is available.
You should consider upgrading via the 'pip install --upgrade pip' command.
```
