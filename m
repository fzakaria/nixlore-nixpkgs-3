From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeorion: fix build fail
Date: Wed, 19 Feb 2020 22:57:07 +0000
Message-ID: <80566.c588516981@nixpkgs.nixlore.dev>
In-Reply-To: <80566@nixpkgs.nixlore.dev>
References: <80566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80566#issuecomment-588516981
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to run `freeorion` with your fix I get the following error:

```
Unable to load OpenGL entry points.

GLEW reported:
Unknown error
terminate called after throwing an instance of '(anonymous namespace)::QuitSignal'
[1]    20095 abort (core dumped)  ./result/bin/freeorion
```

May I ask if I'm probably missing something in my environment or if that's an actual issue with the package? :)
