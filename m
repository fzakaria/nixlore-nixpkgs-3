From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conda-shell: ping: socket: Operation not permitted
Date: Mon, 21 Jan 2019 16:06:18 +0000
Message-ID: <54401.c456123882@nixpkgs.nixlore.dev>
In-Reply-To: <54401@nixpkgs.nixlore.dev>
References: <54401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54401#issuecomment-456123882
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other wrappers fail too, though for a different reason it looks like:

> conda-shell-4.3.31-chrootenv:hed@x1:~$ sudo
sudo: /nix/store/v6l2sacryfr88yqq0pq7sia8wfgm9q31-wrapper.c:203: main: Assertion `!(st.st_mode & S_ISUID) || (st.st_uid == geteuid())' failed.
Aborted
