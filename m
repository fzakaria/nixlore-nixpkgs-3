From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox-cli: replace python by python3
Date: Wed, 01 May 2019 01:07:24 +0000
Message-ID: <59115.c488167567@nixpkgs.nixlore.dev>
In-Reply-To: <59115@nixpkgs.nixlore.dev>
References: <59115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59115#issuecomment-488167567
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this update,
```
> nix-shell -p dropbox-cli --run 'dropbox start -i'
Starting Dropbox...Traceback (most recent call last):
  File "/nix/store/b4k8y53y9lk6avgqbpavm188vqmx1hxs-dropbox-cli-2019.02.14/bin/dropbox", line 1443, in start
    download()
  File "/nix/store/b4k8y53y9lk6avgqbpavm188vqmx1hxs-dropbox-cli-2019.02.14/bin/dropbox", line 294, in download
    import gi
ModuleNotFoundError: No module named 'gi'
```
