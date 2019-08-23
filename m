From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using PROMP_COMMAND in programs.bash.promptInit stopped working in vte terminals
Date: Fri, 23 Aug 2019 04:06:17 +0000
Message-ID: <67312.c524164525@nixpkgs.nixlore.dev>
In-Reply-To: <67312@nixpkgs.nixlore.dev>
References: <67312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67312#issuecomment-524164525
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script does
```
PROMPT_COMMAND="__vte_prompt_command"
```

Should it do `PROMPT_COMMAND+=`?
