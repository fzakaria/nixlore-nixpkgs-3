From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roccat-tools: init at 3.7.1
Date: Fri, 15 Jan 2016 06:56:49 +0000
Message-ID: <12382.c171885811@nixpkgs.nixlore.dev>
In-Reply-To: <12382@nixpkgs.nixlore.dev>
References: <12382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12382#issuecomment-171885811
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga @jgillich could you please let me know if

```
maintainers = [ maintainers.heydojo ];
```

is correct?

@nckx is using a different stanza in a recent commit d1440745c6e6f6ee611679dc30b40cb963724427 and it looks like maintainers.heydojo is blocking a travis-ci pass.
Thanks
