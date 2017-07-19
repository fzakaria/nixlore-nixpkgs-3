From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixpkgs: poor mans doc blocks wip / rfc / etc
Date: Wed, 19 Jul 2017 14:18:49 +0000
Message-ID: <27394.c316402342@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394#issuecomment-316402342
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe an example like
```
  body = ''
    id x
    => x
  '';
```
should be
```
  input = "id 123";
  output = "123";
```
That way we get more flexibility in rendering the examples, and they can be tested automatically.
