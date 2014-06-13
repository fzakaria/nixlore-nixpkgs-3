From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support setting PWD in systemd scripts
Date: Fri, 13 Jun 2014 14:20:15 +0000
Message-ID: <2925.c46016594@nixpkgs.nixlore.dev>
In-Reply-To: <2925@nixpkgs.nixlore.dev>
References: <2925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2925#issuecomment-46016594
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should already be supported by setting:

```
serviceConfig.WorkingDirectory = "/bla";
```

in the service definition.
