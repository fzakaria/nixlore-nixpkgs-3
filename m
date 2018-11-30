From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cht-sh: init at unstable-2018-11-02
Date: Fri, 30 Nov 2018 22:00:59 +0000
Message-ID: <51236.c443352869@nixpkgs.nixlore.dev>
In-Reply-To: <51236@nixpkgs.nixlore.dev>
References: <51236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51236#issuecomment-443352869
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, the help menu displays
```
Usage:

    .cht.sh-wrapped --help           show this help
    .cht.sh-wrapped --shell [LANG]   shell mode (open LANG if specified)
    .cht.sh-wrapped QUERY            process QUERY and exit
```
**.cht.sh-wrapped**

Tried setting `--argv0` with `wrapProgram` but to no avail.
