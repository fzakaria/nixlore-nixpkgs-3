From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: init at 20200408
Date: Wed, 29 Apr 2020 13:55:30 +0000
Message-ID: <85982.c621225199@nixpkgs.nixlore.dev>
In-Reply-To: <85982@nixpkgs.nixlore.dev>
References: <85982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85982#issuecomment-621225199
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested running the commands. Sorry for the delay.

batman works but it prints the whole man page (it's like it's not using less).

prettybat seems fine using all the formatter.

```
❯ ./batgrep -t toml reqwest ~/dev/
/nix/store/g9skvj9cvyyn837k04gghhgrvwi8z84f-bat-extras-batgrep-20200408/bin/.batgrep-wrapped: line 137: less -R: command not found
```

```
❯ ./batwatch ~/tmp/bleh.sh 
/nix/store/klpfbc1m2s2xmvr79k0x0l644yfdrakq-bat-extras-batwatch-20200408/bin/.batwatch-wrapped: line 359: less -R: command not found
```
