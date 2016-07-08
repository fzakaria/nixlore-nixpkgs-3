From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autojump fails "undefined symbol: _PyCodecInfo_GetIncrementalEncoder"
Date: Fri, 08 Jul 2016 19:34:06 +0000
Message-ID: <16790.c231452444@nixpkgs.nixlore.dev>
In-Reply-To: <16790@nixpkgs.nixlore.dev>
References: <16790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16790#issuecomment-231452444
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, that  works.

```
sh-4.3$ env -i /nix/store/crvgrgvya6ggj67qknbs6aq7lp03n9v1-python-2.7.11/bin/python -c "import io"
sh-4.3$ echo $?
0
```

I guess my environment is somehow messed up 😞 .
